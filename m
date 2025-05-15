From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csdevkit: remove update script
Date: Thu, 15 May 2025 03:20:38 +0000
Message-ID: <407178.c2882106135@nixpkgs.nixlore.dev>
In-Reply-To: <407178@nixpkgs.nixlore.dev>
References: <407178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407178#issuecomment-2882106135
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Since #404503 has already provided a default update script for vscode-utils.buildVscodeExtension, it should be sufficient to replace the update script functionality of this package.

Oh I hadn't seen that PR, thanks for your work!

The same is being done in `ms-dotnettools.csharp` so I assume we can get rid of that update script as well?
