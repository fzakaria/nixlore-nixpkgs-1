From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-meta: add defaults for messenger
Date: Tue, 16 Jul 2024 18:51:36 +0000
Message-ID: <307803.rc1679918579@nixpkgs.nixlore.dev>
In-Reply-To: <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev> <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803#discussion_r1679918579
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-sqlite.nix b/nixos/tests/matrix/mautrix-meta-sqlite.nix
> @@ -150,7 +152,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
>                    assert isinstance(response, RoomInviteResponse)
>  
>                    callback = functools.partial(
> -                      message_callback, matrix, "Hello, I'm an Instagram bridge bot."
> +                      message_callback, matrix, "Hello, I'm an mautrix bridge bot."

typo
