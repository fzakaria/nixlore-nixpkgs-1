From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nvidia X11
Date: Sun, 05 Jan 2025 21:48:19 +0000
Message-ID: <371259.c2571761259@nixpkgs.nixlore.dev>
In-Reply-To: <371259@nixpkgs.nixlore.dev>
References: <371259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371259#issuecomment-2571761259
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You making the derivatiation was a little mistake I fixed in this pr 
https://github.com/NixOS/nixpkgs/pull/365711
Basically there where the wrong drivers used when using stable should work properly by now I hope
