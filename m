From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Tue, 26 Aug 2025 15:31:05 +0000
Message-ID: <412656.rc2301382849@nixpkgs.nixlore.dev>
In-Reply-To: <412656.patch.04cf583ae2a0@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev> <412656.patch.04cf583ae2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#discussion_r2301382849
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wuimg/package.nix b/pkgs/by-name/wu/wuimg/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  postInstall = ''
> +    install -Dm755 src/wuconv $out/bin
> +  '';
> +
> +  meta = with lib; {

Same preference
