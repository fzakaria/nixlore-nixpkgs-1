From: "Thomashighbaugh" <Thomashighbaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PhotoGIMP
Date: Fri, 27 Dec 2024 02:22:51 +0000
Message-ID: <350520.c2563244425@nixpkgs.nixlore.dev>
In-Reply-To: <350520@nixpkgs.nixlore.dev>
References: <350520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350520#issuecomment-2563244425
X-GitHub-Login: Thomashighbaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to use that package's configuration, you can always dump the content of the folder  `.var/app/org.gimp.GIMP/config/GIMP/2.10` from the project into your user directory at `$HOME/.config/GIMP/2.10/` (on Linux, adjust for OS if different) and it will give your user the same experience as installing it globally would.
