From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teams-for-linux
Date: Thu, 26 Sep 2024 01:20:30 +0000
Message-ID: <344550.c2375549927@nixpkgs.nixlore.dev>
In-Reply-To: <344550@nixpkgs.nixlore.dev>
References: <344550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344550#issuecomment-2375549927
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on hydra https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.teams-for-linux.x86_64-linux
You're trying to build without sandbox, which it's complaining about and bailing on. We create builds with sandbox in mind.
