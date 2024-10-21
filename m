From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Mon, 21 Oct 2024 11:17:09 +0000
Message-ID: <349470.rc1808585961@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1808585961
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Powerful android apk resources editor";
> +    maintainers = with lib.maintainers; [ ulysseszhan ];
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    homepage = "https://github.com/REAndroid/APKEditor";
> +    executables = [ "APKEditor" ];

Nit: Could you set it as mainProgram too?
