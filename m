From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw: custom build of OpenSceneGraph is missing `osgdb_dae.so`
Date: Sun, 01 Sep 2024 16:01:25 +0000
Message-ID: <326874.c2323407483@nixpkgs.nixlore.dev>
In-Reply-To: <326874@nixpkgs.nixlore.dev>
References: <326874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326874#issuecomment-2323407483
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I’ve went to fix that. it actually was removed at https://github.com/NixOS/nixpkgs/pull/290366 , by someone that I think thought that opencollada could replace collada-dom.
