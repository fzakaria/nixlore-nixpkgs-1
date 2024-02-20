From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Tue, 20 Feb 2024 20:15:51 +0000
Message-ID: <290077.rc1496436666@nixpkgs.nixlore.dev>
In-Reply-To: <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev> <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#discussion_r1496436666
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -25,6 +25,18 @@ let
>      substituteAllInPlace $out/bin/disable-breaking-updates.py
>      chmod +x $out/bin/disable-breaking-updates.py
>    '';
> +  fixKrisp = runCommand "fix-krisp.py"

add to `passthru`
