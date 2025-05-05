From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noi: init at 0.4.0
Date: Mon, 05 May 2025 19:27:09 +0000
Message-ID: <403196.rc2074056559@nixpkgs.nixlore.dev>
In-Reply-To: <403196.patch.329c2dc6b8b0@nixpkgs.nixlore.dev>
References: <403196@nixpkgs.nixlore.dev> <403196.patch.329c2dc6b8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403196#discussion_r2074056559
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      install -m 444 -D ${contents}/Noi.desktop -t $out/share/applications
> +    '';
> +
> +  meta = {
> +    description = "AI-enhanced, customizable browser designed to streamline your digital experience";
> +    homepage = "https://noi.nofwl.com";
> +    maintainers = with lib.maintainers; [ lurgrid ];
> +    license = lib.licenses.unfree;

Can you add the line `sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];` ?
