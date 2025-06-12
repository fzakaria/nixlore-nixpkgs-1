From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Thu, 12 Jun 2025 04:55:24 +0000
Message-ID: <416030.rc2141713008@nixpkgs.nixlore.dev>
In-Reply-To: <416030.rc2141675071@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev> <416030.rc2141675071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#discussion_r2141713008
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix b/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Simple completion script for pinyin, written in rust";
> +    homepage = "https://github.com/AOSC-Dev/bash-pinyin-completion-rs";
> +    changelog = "https://github.com/AOSC-Dev/bash-pinyin-completion-rs/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

> This indicates that the license is Plus and the developer is not using it correctly.

Well…the referenced section is just a template recommendation and does not indicate that the project is licensed under GPL-3.0-or-later. It also doesn’t mean the upstream is “using it incorrectly.”

The upstream maintainer probably just copied the LICENSE file from the GNU website — that section appears in every copy of the GPL license.
