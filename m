From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 21:37:19 +0000
Message-ID: <329005.rc1687167921@nixpkgs.nixlore.dev>
In-Reply-To: <329005.rc1685880759@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev> <329005.rc1685880759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687167921
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
> @@ -44,6 +45,8 @@ melpaBuild {
>      yasnippet
>    ];
>  
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

I will adopt them, then.

https://github.com/NixOS/nixpkgs/pull/329248
https://github.com/NixOS/nixpkgs/pull/329249
