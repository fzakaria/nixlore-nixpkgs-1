From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.0 -> 2.25.1
Date: Wed, 29 May 2024 08:20:01 +0000
Message-ID: <314489.c2136824252@nixpkgs.nixlore.dev>
In-Reply-To: <314489@nixpkgs.nixlore.dev>
References: <314489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314489#issuecomment-2136824252
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there is a mistake in `update.sh` script.

[This condition](https://github.com/NixOS/nixpkgs/blob/1a3083329d464245d1187849a32a49bb9d52559c/pkgs/servers/geospatial/geoserver/update.sh#L17) will terminate the script before extensions could be updated.
