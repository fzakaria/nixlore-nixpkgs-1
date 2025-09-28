From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delugia-code: init at v2404.23
Date: Sun, 28 Sep 2025 07:14:53 +0000
Message-ID: <389348.rc2384785720@nixpkgs.nixlore.dev>
In-Reply-To: <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
References: <389348@nixpkgs.nixlore.dev> <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389348#discussion_r2384785720
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delugia-code/package.nix b/pkgs/by-name/de/delugia-code/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +  meta = {
> +    description = "Cascadia Code with Nerd Fonts";
> +    homepage = "https://github.com/adam7/delugia-code";
> +    changelog = "https://github.com/adam7/delugia-code/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.evythedemon ];
> +    platforms = lib.platforms.all;

Does not seem to build on darwin https://github.com/qweered/nixpkgs-review-gha/actions/runs/18070841154/job/51420379486
