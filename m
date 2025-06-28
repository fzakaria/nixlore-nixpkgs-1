From: "MaikoTan" <MaikoTan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-signoff: init at 0.2.1
Date: Sat, 28 Jun 2025 00:50:18 +0000
Message-ID: <420446.rc2173063085@nixpkgs.nixlore.dev>
In-Reply-To: <420446.rc2171090174@nixpkgs.nixlore.dev>
References: <420446@nixpkgs.nixlore.dev> <420446.rc2171090174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420446#discussion_r2173063085
X-GitHub-Login: MaikoTan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-signoff/package.nix b/pkgs/by-name/gh/gh-signoff/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    install -D -m755 "gh-signoff" "$out/bin/gh-signoff"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/gh-signoff" \
> +      --prefix PATH : "${
> +        lib.makeBinPath [
> +          gh

Okay, I'll try that instead.
