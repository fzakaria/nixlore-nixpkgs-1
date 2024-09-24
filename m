From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 17:33:09 +0000
Message-ID: <344251.c2371903660@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2371903660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC ofborg will now complain about any usages of the package.
Also this is generally pretty bad UX and over time will teach people to ignore warnings. 

Why not place a version file next to the database and exit if that mismatches? Or display an error with zenity? Then people can act accordingly.

Maybe also rm the file but then data might be lost on accident?
