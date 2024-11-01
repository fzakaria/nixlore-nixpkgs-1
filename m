From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: 4.0.2 -> 4.0.3
Date: Fri, 01 Nov 2024 17:03:25 +0000
Message-ID: <352363.c2452240850@nixpkgs.nixlore.dev>
In-Reply-To: <352363@nixpkgs.nixlore.dev>
References: <352363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352363#issuecomment-2452240850
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am not having any issues building `mapnik` on my system:

4 packages failed to build:
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist

6 packages built:
- apacheHttpdPackages.mod_tile
- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
