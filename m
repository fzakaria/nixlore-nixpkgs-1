From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 01 Jul 2024 05:37:20 +0000
Message-ID: <316252.r2150451173@nixpkgs.nixlore.dev>
In-Reply-To: <316252@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#pullrequestreview-2150451173
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

How fortunate, that version 0.2.0 was released while this PR is still under review and `leaveDotGit` and `git` in `nativeBuildInputs` are no longer necessary 🥳

If you wanted to go above and beyond with this PR, please consider formatting it using:
`nix run <a href='https://github.com/NixOS/nixfmt?tab=readme-ov-file#nixfmt'>github:NixOS/nixfmt</a> -- pkgs/by-name/ot/otree/package.nix`

Reviewed-by: afh <afh@users.noreply.github.com>
