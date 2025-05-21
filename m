From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: newest version hardcodes /bin/bash for sd_generic/GenericExecuteSynth
Date: Wed, 21 May 2025 13:12:31 +0000
Message-ID: <409229.c2897923481@nixpkgs.nixlore.dev>
In-Reply-To: <409229@nixpkgs.nixlore.dev>
References: <409229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409229#issuecomment-2897923481
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardcoding is introduced by the upstream PR brailcom/speechd#888 and first released with version 0.12.0, but the `speechd` in the `master` branch of Nixpkgs is currently of version 0.11.5. How did you trigger it?
