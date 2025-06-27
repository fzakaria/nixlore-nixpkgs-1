From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: assembly mode fails to open because PySide2 can't be found
Date: Fri, 27 Jun 2025 18:53:34 +0000
Message-ID: <420391.c3014077605@nixpkgs.nixlore.dev>
In-Reply-To: <420391@nixpkgs.nixlore.dev>
References: <420391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420391#issuecomment-3014077605
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Initializing /home/awilliams/.local/share/FreeCAD/Mod/ModernUI... failed`
This is the theory because the log says its pulling from your `~/.local`
