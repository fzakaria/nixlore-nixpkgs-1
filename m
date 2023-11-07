From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing per-user profile
Date: Tue, 07 Nov 2023 21:49:54 +0000
Message-ID: <266142.c1800236410@nixpkgs.nixlore.dev>
In-Reply-To: <266142@nixpkgs.nixlore.dev>
References: <266142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266142#issuecomment-1800236410
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rm ~/.nix-profile` carried over from the old install's home partition, fixed the `nix-env -iA hello` example
and after another `nix-channel --update` home-manager finds its channel and installs successfully
