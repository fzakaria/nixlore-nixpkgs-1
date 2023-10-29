From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Sun, 29 Oct 2023 20:09:23 +0000
Message-ID: <261889.c1784212895@nixpkgs.nixlore.dev>
In-Reply-To: <261889@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#issuecomment-1784212895
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds - I found the error and it stems from missing tree-sitter plugins. You can print file formats that don't have a missing tree-sitter plugin, e.g. ./default.nix (:

I then found an issue when you try to install a new language to tree-sitter that I'm working on.
