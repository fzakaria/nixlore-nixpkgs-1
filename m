From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: assembly mode fails to open because PySide2 can't be found
Date: Fri, 27 Jun 2025 18:48:21 +0000
Message-ID: <420391.c3014067589@nixpkgs.nixlore.dev>
In-Reply-To: <420391@nixpkgs.nixlore.dev>
References: <420391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420391#issuecomment-3014067589
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like it shouldn't be a thing on NixOS, but somehow I fixed it by removing it from my configuration, switching to a FreeCAD-less configuration, rebooting, and readding it.
