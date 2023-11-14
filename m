From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: add meta.mainProgram attribute
Date: Tue, 14 Nov 2023 05:41:44 +0000
Message-ID: <267330.c1809581738@nixpkgs.nixlore.dev>
In-Reply-To: <267330@nixpkgs.nixlore.dev>
References: <267330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267330#issuecomment-1809581738
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattmelling I think that the documentation on nix run is a bit outdated because the assumption that pname and mainProgram is the same has been deprecated as can be seen in @Guanran928 warning message. (It can be found on line 149 in meta.nix last time I checked) ☺️
