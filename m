From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zs: init at 0.4.1
Date: Fri, 03 Nov 2023 18:16:22 +0000
Message-ID: <265245.rc1382070958@nixpkgs.nixlore.dev>
In-Reply-To: <265245.rc1382044126@nixpkgs.nixlore.dev>
References: <265245@nixpkgs.nixlore.dev> <265245.rc1382044126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265245#discussion_r1382070958
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extremely minimal static site generator written in Go";
> +    homepage = "https://git.mills.io/prologic/zs";
> +    changelog = "https://git.mills.io/prologic/zs/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [adtya];

Made the changes for this
