From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 18 Sep 2025 22:14:45 +0000
Message-ID: <355116.r3242214731@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#pullrequestreview-3242214731
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, there was some recent discussion from a longstanding thread around adapting Slicer for flatpak, but more notably particulars in inputting offline dependencies:

- https://discourse.slicer.org/t/interest-to-create-flatpak-for-3d-slicer-have-issue-with-guisupportqtopengl-not-found/16532/37

> Also, this isn't a source build due to the the source build seemingly requiring git clones that aren't able to be disabled with a cmake variable as far as I can tell.

Sounds like this now may be more viable to achieve since last visited. From discourse thread:

> There are workarounds for this and the 3D Slicer CMake infrastructure has some support for inputting offline dependencies.

Perhaps worth asking the maintainers commenting in that thread.

Edit: Related issue on offline builds:

- https://github.com/Slicer/Slicer/issues/7186
