From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Thu, 10 Jul 2025 06:30:34 +0000
Message-ID: <417613.c3055811878@nixpkgs.nixlore.dev>
In-Reply-To: <417613@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#issuecomment-3055811878
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This work for me. 
with llvmpipehook,  now `xvfb-run glxinfo -B` will show mesa llvmpipe. (before that will not)

However, changing xvfb will cause mass rebuild that i cannot build vtk in a short time.
I guess this should be a separate staging pr?
