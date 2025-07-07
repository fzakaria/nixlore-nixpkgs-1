From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcagent: init at 0.1.0
Date: Mon, 07 Jul 2025 05:37:02 +0000
Message-ID: <422575.rc2189014234@nixpkgs.nixlore.dev>
In-Reply-To: <422575.patch.0db06a37df5c@nixpkgs.nixlore.dev>
References: <422575@nixpkgs.nixlore.dev> <422575.patch.0db06a37df5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422575#discussion_r2189014234
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    changelog = "https://codeberg.org/librecast/lcagent/src/tag/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "lcagent is the Librecast multicast agent.";
> +    mainProgram = "lcagent";
> +    homepage = "https://librecast.net/lcagent.html";
> +    license = [
> +      lib.licenses.gpl2
> +      lib.licenses.gpl3

Plain `gplN` are deprecated, use `gplNOnly` or `gplNPlus` (-or-later)
