From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: add goSum attribute to make goModules rebuild
Date: Thu, 24 Apr 2025 18:12:25 +0000
Message-ID: <399532.c2828489375@nixpkgs.nixlore.dev>
In-Reply-To: <399532@nixpkgs.nixlore.dev>
References: <399532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399532#issuecomment-2828489375
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, before I lock this I'm going to clarify a few things.

1. I am not an employee, just have a contract with DetSys where I work on fixing bugs.
2. This PR was open for almost a week in which anyone could review or merge.
3. Mic92 and many other contributors including myself can be busy so as long at the change isn't massive, it's fine.
4. I could've merged this myself but I don't merge my own changes unless I am a maintainer and it's been reviewed.

This PR added 16 new lines which caused 0 rebuilds, there's nothing dangerous that this change could be used to take advantage of nix. It simply added a suffix based on the store path to a derivation name.
