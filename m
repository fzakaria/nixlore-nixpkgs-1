From: "Yaksinikos" <Yaksinikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw: custom build of OpenSceneGraph is missing `osgdb_dae.so`
Date: Wed, 02 Jul 2025 16:20:45 +0000
Message-ID: <326874.c3028479868@nixpkgs.nixlore.dev>
In-Reply-To: <326874@nixpkgs.nixlore.dev>
References: <326874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326874#issuecomment-3028479868
X-GitHub-Login: Yaksinikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This will actually be an even bigger issue in 0.49, because OpenMW won't even launch without the DAE loader, as they added a check upstream.


Just updated my OpenMW on Arch Linux, and voila - it's returning "`Missing OSG plugin: osgPlugins-3.6.5/osgdb_dae.so
`
