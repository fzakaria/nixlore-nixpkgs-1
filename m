From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.visualstudiotoolsforunity.vstuc: init at 1.0.4
Date: Sun, 24 Nov 2024 18:24:34 +0000
Message-ID: <354214.c2496155874@nixpkgs.nixlore.dev>
In-Reply-To: <354214@nixpkgs.nixlore.dev>
References: <354214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354214#issuecomment-2496155874
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about the license, as it seems to be [very custom](https://marketplace.visualstudio.com/items/VisualStudioToolsForUnity.vstuc/license). Should I just add another entry to `lib.licenses`?

Custom licenses are usually just specified as `unfree` or `free`. In this case it is unfree. Just look at the very first clause

> (a) Use with In-Scope Products and Services. **You may install and use the Software only with** Microsoft Visual Studio Code, vscode.dev, GitHub Codespaces (“Codespaces”) from GitHub, Inc. (“GitHub”), and successor Microsoft, GitHub, and other Microsoft affiliates’ products and services (collectively, the “In-Scope Products and Services”).
