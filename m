From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-docs-view: init at 2023-10-19
Date: Thu, 14 Dec 2023 23:25:56 +0000
Message-ID: <274128.c1856944928@nixpkgs.nixlore.dev>
In-Reply-To: <274128@nixpkgs.nixlore.dev>
References: <274128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274128#issuecomment-1856944928
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this tested on `x86_64-darwin`. It appears that the `:DocsViewToggle` command that comes with the plugin is broken, but `:DocsViewUpdate` showed the sidebar so I suppose the plugin is working.

Were you able to test this yourself and confirm it functioned the way you need it to function?
