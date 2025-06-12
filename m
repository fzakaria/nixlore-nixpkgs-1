From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Thu, 12 Jun 2025 04:32:29 +0000
Message-ID: <416030.rc2141693764@nixpkgs.nixlore.dev>
In-Reply-To: <416030.rc2141675071@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev> <416030.rc2141675071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#discussion_r2141693764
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

The section you referred to — “[How to Apply These Terms to Your New Programs](https://github.com/AOSC-Dev/bash-pinyin-completion-rs/blob/c4cfe13c1febe3da546d877314fb4df5aa15fff5/LICENSE#L623)” — is not sufficient on its own to determine whether a project is licensed under gpl3only or gpl3Plus.

Unless the upstream maintainer has explicitly stated their licensing intent, or the source code itself clearly references “any later version” of the GPL, I believe it’s important not to assume the “or later” clause applies.

For reference, please see:
 - https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206#how-to-determine-license-3
 - https://www.gnu.org/licenses/identify-licenses-clearly.html
