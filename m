From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Thu, 10 Jul 2025 05:48:03 +0000
Message-ID: <417613.c3055678621@nixpkgs.nixlore.dev>
In-Reply-To: <417613@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#issuecomment-3055678621
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vtk and pyvista do their headless check on ubuntu server with xvfb backend, is nixpkgs#xvfb diff from that xvfb in debian/ubuntu in lacking opengl support?
also, are you against or for if i choose weston as a replacement of xvfb for doing headless display check.
