From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Fix AST of Nix in all markdown files
Date: Thu, 28 Mar 2024 08:15:42 +0000
Message-ID: <299554.c2024641142@nixpkgs.nixlore.dev>
In-Reply-To: <299554@nixpkgs.nixlore.dev>
References: <299554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299554#issuecomment-2024641142
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the commit message that @fricklerhandwerk suggested and also linked Robert's comment there.

@DanielSidhion partly. I wrote a script that finds the issues, the fixing of the 600+ issues was a manual process. The script does not exist anymore because it has since grown into a full utility to analyze the nix formatting in markdown files and to automatically fix it if needed. I plan to upstream this along a full reformat (see https://github.com/NixOS/nixpkgs/pull/299554#issuecomment-2023877402) and a GitHub workflow that ensures that people don't accidentially break it again :)
