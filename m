From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: inputDerivation: fix for __structuredAttrs = true
Date: Thu, 26 Dec 2024 16:33:30 +0000
Message-ID: <368226.c2562935953@nixpkgs.nixlore.dev>
In-Reply-To: <368226@nixpkgs.nixlore.dev>
References: <368226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368226#issuecomment-2562935953
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg failed to build `tests.stdenv` on x86_64-darwin due to time out after 3600 seconds, which is quite common among the OfBorg Darwin builders and a long build like this.
