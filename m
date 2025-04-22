From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sip: Fixed non-deterministic timestamps in wheel files
Date: Tue, 22 Apr 2025 08:36:28 +0000
Message-ID: <397335.c2820586453@nixpkgs.nixlore.dev>
In-Reply-To: <397335@nixpkgs.nixlore.dev>
References: <397335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397335#issuecomment-2820586453
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this has the desired effect for https://github.com/NixOS/nixpkgs/issues/383885

Quite some rebuilds but not a 'mass' rebuild I think. Conceptually not a big change. This package is not maintained in nixpkgs.
