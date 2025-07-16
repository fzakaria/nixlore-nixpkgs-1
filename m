From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reuse Nixos Installation USB, nixos is permanently stored in my USB
Date: Wed, 16 Jul 2025 07:04:03 +0000
Message-ID: <425231.c3077202706@nixpkgs.nixlore.dev>
In-Reply-To: <425231@nixpkgs.nixlore.dev>
References: <425231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425231#issuecomment-3077202706
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lost+found is a special folder on ext* kind of filesystems, which is used by FS integrity checking tools in some complicated cases.

Glad that you have found a tool that worked! 

It's pretty normal to find that you don't really have the problems that Nix tries to solve…
