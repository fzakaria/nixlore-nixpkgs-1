From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw: custom build of OpenSceneGraph is missing `osgdb_dae.so`
Date: Sat, 28 Dec 2024 05:08:51 +0000
Message-ID: <326874.c2564185233@nixpkgs.nixlore.dev>
In-Reply-To: <326874@nixpkgs.nixlore.dev>
References: <326874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326874#issuecomment-2564185233
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marius851000 heads up that you're going to need to patch collada-dom when you update OpenMW: https://github.com/rdiankov/collada-dom/issues/42
