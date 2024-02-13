From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/stub-ld: init module"
Date: Tue, 13 Feb 2024 11:17:11 +0000
Message-ID: <287246.c1941266062@nixpkgs.nixlore.dev>
In-Reply-To: <287246@nixpkgs.nixlore.dev>
References: <287246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287246#issuecomment-1941266062
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, I'd rather put the energy towards a fix than argue.

Fundamentally, we have to avoid creating new instances of nixpkgs. I haven't benchmarked it, but they tend to be pretty expensive eval-wise. And both issues are related to this.

Anyways, I found a better compromise in #288509.
