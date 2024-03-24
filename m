From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fzf: 0.47.0 -> 0.49.0
Date: Sun, 24 Mar 2024 17:52:00 +0000
Message-ID: <298692.rc1536871101@nixpkgs.nixlore.dev>
In-Reply-To: <298692.patch.e3812e187592@nixpkgs.nixlore.dev>
References: <298692@nixpkgs.nixlore.dev> <298692.patch.e3812e187592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298692#discussion_r1536871101
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -246,6 +246,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `xxd` has been moved from `vim` default output to its own output to reduce closure size. The canonical way to reference it across all platforms is `unixtools.xxd`.
>  
> +- `programs.fzf.keybindings` and `programs.fzf.fuzzyCompletion` got replaced by `programs.fzf.enabled` as shell-completion is included in the fzf-binary now there is no easy option to load completion and keybindings seperatly. Please consult fzf-documentation on how to configure/disable certain keybindings.

seperatly -> separately
