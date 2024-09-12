From: "oliver-ni" <oliver-ni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-applet-commandoutput: init at 13
Date: Thu, 12 Sep 2024 19:18:06 +0000
Message-ID: <341426.rc1757457049@nixpkgs.nixlore.dev>
In-Reply-To: <341426.rc1757297430@nixpkgs.nixlore.dev>
References: <341426@nixpkgs.nixlore.dev> <341426.rc1757297430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341426#discussion_r1757457049
X-GitHub-Login: oliver-ni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-commandoutput/package.nix b/pkgs/by-name/pl/plasma-applet-commandoutput/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/Zren/plasma-applet-commandoutput/blob/${finalAttrs.src.rev}/Changelog.md";
> +    description = "Run a command periodically and render its output";
> +    homepage = "https://github.com/Zren/plasma-applet-commandoutput";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ ];

I can maintain it, if that's what you're asking. I'm not in `lib.maintainers`, though... should I add myself?
