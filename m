From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: allow dependencies on other VSCode extensions
Date: Thu, 12 Sep 2024 00:26:37 +0000
Message-ID: <331738.c2345020932@nixpkgs.nixlore.dev>
In-Reply-To: <331738@nixpkgs.nixlore.dev>
References: <331738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331738#issuecomment-2345020932
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll drop my thoughts here.

Forgo this plan. Unless someone dedicates themselves to mirroring updates from vscode, coverage will likely be limited and you experience breakages / outdated versions.

Personally, I have transitioned to a DevContainer based workflow and dumped the majority of my extensions to be installed per-project, my overlay updates on a weekly cadence using the bash script in the repository. I have not had any problems with linker issues or any of the classic issues specific to NixOS since.

If you truly have some extension that will not work without being in nixpkgs, that should really be the only the case it should be added in my opinion.
