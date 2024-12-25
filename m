From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Wed, 25 Dec 2024 11:05:51 +0000
Message-ID: <366299.c2561839583@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2561839583
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using unstable and 24.11 in my flakes

In the past I've run into issues with other Python applications where different versions of glibc were targeted by the host application and the C/C++ components of various python modules being loaded, this has tended to be when mixing and matching versions of Nixpkgs. Can you confirm everything is definitely using the same glibc version.
