From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Wed, 04 Jun 2025 03:59:15 +0000
Message-ID: <405747.c2938369008@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#issuecomment-2938369008
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your welcome,

Regarding package description as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> Not start with the package name.
>
> More generally, it should not refer to the package name.

"Polygon Mesh Processing Library" is the expanded acronym of the package's project name (`pmp-library`).

"Library for processing and visualizing polygon surface meshes" is better for describing the package itself. "C++ Library for processing and visualizing polygon surface meshes" would also work as well. This is also taken from the project homepage (https://www.pmp-library.org/)

> MIT-style license

Agh, well that's not good. I think we have to contact upstream in this case since this is a legal issue now. If you wish to open up an issue in upstream's GitHub issue tracker that's up to you since this possibly blocks inclusion into nixpkgs until this is settled.

Otherwise someone in nixpkgs legal should look at this since I'm not a lawyer.
