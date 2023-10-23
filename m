From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Mon, 23 Oct 2023 21:51:09 +0000
Message-ID: <263010.c1776078585@nixpkgs.nixlore.dev>
In-Reply-To: <263010@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#issuecomment-1776078585
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, with all of the fluff out of the way, this way of packaging won't work as there's IFD, which generally isn't allowed in nixpkgs. Python packages in nixpkgs should be written with `buildPythonApplication`/`buildPythonPackage` (in this case the former as we don't care about python modules I assume).
