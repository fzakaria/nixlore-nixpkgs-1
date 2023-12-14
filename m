From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current linuxPackages_rt_6_1 kernel has ext4 corruption bug
Date: Thu, 14 Dec 2023 07:25:56 +0000
Message-ID: <274136.c1855301762@nixpkgs.nixlore.dev>
In-Reply-To: <274136@nixpkgs.nixlore.dev>
References: <274136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274136#issuecomment-1855301762
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are automated. You can run the update script, but note that 6.1.66 has another, different regression, though a less severe one, so ideally we'd want a new upstream release for 6.1.6_7_.
