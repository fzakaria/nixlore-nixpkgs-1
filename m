From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 12:23:01 +0000
Message-ID: <413207.rc2120986524@nixpkgs.nixlore.dev>
In-Reply-To: <413207.rc2120893979@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev> <413207.rc2120893979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#discussion_r2120986524
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unibear/package.nix b/pkgs/by-name/un/unibear/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A lean TUI AI assistant: run your tools, stay in control, no magic tricks.";
> +    homepage = "https://github.com/kamilmac/unibear";
> +    license = lib.licenses.mit;
> +    mainProgram = finalAttrs.pname;

I didn't know that. I thought we don't want to have repeating code, that's why I used the attribute. But good to know!
