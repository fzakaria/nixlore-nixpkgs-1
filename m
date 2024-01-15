From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: mark source-based releases as broken if cudaSupport is false
Date: Mon, 15 Jan 2024 22:27:50 +0000
Message-ID: <280431.c1892830221@nixpkgs.nixlore.dev>
In-Reply-To: <280431@nixpkgs.nixlore.dev>
References: <280431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280431#issuecomment-1892830221
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC there are some packages that try using CUDA at runtime and fall back on CPU. Admittedly I don't remember who's doing this (maybe blender or something like that?), or if they're source builds.

Not in the `cudaPackages` namespace though?
