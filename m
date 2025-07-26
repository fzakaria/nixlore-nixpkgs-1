From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Deprecation detection mechanism for NixOS module options
Date: Sat, 26 Jul 2025 09:36:36 +0000
Message-ID: <416984.c3121566770@nixpkgs.nixlore.dev>
In-Reply-To: <416984@nixpkgs.nixlore.dev>
References: <416984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416984#issuecomment-3121566770
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unrelated to the issue, but you should be using `lib.mkMerge` (not `//`) in the module system.

Thanks, fixed.
