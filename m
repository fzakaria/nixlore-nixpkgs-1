From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 10:20:08 +0000
Message-ID: <299451.rc1551403440@nixpkgs.nixlore.dev>
In-Reply-To: <299451.rc1551368836@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.rc1551368836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551403440
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/platformsh/cli";
> +    description = "The unified tool for managing your Upsun services from the command line.";
> +    maintainers = with maintainers; [ spk ];
> +    license = lib.licenses.mit;
> +    platforms = with platforms; unix;

Ooops thanks, yes indeed I think I prefer to add linux only first since I don't have the hardware to test for darwin
