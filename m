From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 7.1.0
Date: Mon, 13 May 2024 14:07:44 +0000
Message-ID: <310412.c2107673679@nixpkgs.nixlore.dev>
In-Reply-To: <310412@nixpkgs.nixlore.dev>
References: <310412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310412#issuecomment-2107673679
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should update PR to the new version. When you do it remember to change the PR title and that there is only one commit adding the package (squash the new commit you make when you change the version and hash) preferably using `git --force-with-lease`.
