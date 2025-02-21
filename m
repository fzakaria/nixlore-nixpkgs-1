From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace gitUpdater with nix-update-script (part 1)
Date: Fri, 21 Feb 2025 23:09:13 +0000
Message-ID: <383218.c2675796336@nixpkgs.nixlore.dev>
In-Reply-To: <383218@nixpkgs.nixlore.dev>
References: <383218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383218#issuecomment-2675796336
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @qweered Is there another reason for replacing gitUpdate with nix-update-script except than it has a higher usage number? Is gitUpdate getting deprecated? Did you check that everything stays working?
> 
> As far as I can tell, nix-update-script did not work for me in various cases while gitUpdate works perfectly fine there. So I'm wondering if there's more behind this effort.

Higher usage, consistency, less refactorings later. Please point me to the issues you have with nix-update-script
