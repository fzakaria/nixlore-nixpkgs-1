From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add .cursor to gitignore
Date: Fri, 20 Jun 2025 16:13:51 +0000
Message-ID: <418373.c2992170145@nixpkgs.nixlore.dev>
In-Reply-To: <418373@nixpkgs.nixlore.dev>
References: <418373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418373#issuecomment-2992170145
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a project specific ignore because the .gitignore file belongs to this project. A global ignore would be applied in your personal git config: https://git-scm.com/docs/gitignore#_configuration or in `$GIT_DIR/info/exclude`

If set globally in your config you can still explicitly `git add .cursor` in projects where you want it committed.
Or for your personal ignore for just this project:

`echo ".cursor" >> .git/info/exclude`
