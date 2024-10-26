From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 19:51:21 +0000
Message-ID: <349470.rc1817919715@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817919715
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/smali/default.nix b/pkgs/by-name/ap/apkeditor/smali/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      install -Dm644 smali/build/libs/*-fat.jar $out/${self.outJar}
> +      runHook postInstall
> +    '';
> +
> +    # https://github.com/JesusFreke/smali/blob/master/NOTICE
> +    meta.license = with lib.licenses; [
> +      asl20
> +      free

This needs an explanation.
