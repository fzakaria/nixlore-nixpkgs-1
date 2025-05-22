From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Thu, 22 May 2025 17:20:00 +0000
Message-ID: <409677.c2902006637@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2902006637
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove lock file  from the syystem fully (`rm -f flake.lock`) and rerun - the same, above warning is appeared
one of the package from unstable, it's uses under systemPackages but not passed to HM
