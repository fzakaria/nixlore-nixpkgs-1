From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: nvimRequireChecks and nvimSkipModules for new nvimRequireCheckHook
Date: Mon, 02 Dec 2024 21:53:04 +0000
Message-ID: <360800.c2513006206@nixpkgs.nixlore.dev>
In-Reply-To: <360800@nixpkgs.nixlore.dev>
References: <360800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360800#issuecomment-2513006206
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 If I understand correctly, this PR does nothing without  https://github.com/NixOS/nixpkgs/pull/352277 ?
 in which case it is dead code and it is not good practice to merge dead code.

>  we dont cause constant conflicts in the github actions for master -> staging-next -> staging cycle due to the single file - multiple source files we have that will be touched constantly with new plugins.

Are you talking about pkgs/applications/editors/vim/plugins/overrides.nix ? in my experience it's pretty straightforward to rebase, the chunks are easily identifiable and it's part of the PR process.

> The linked comment are build failures. 

Sry for the link, I just meant the PR in general, not the specific comment my bad
