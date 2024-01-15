From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: mark source-based releases as broken if cudaSupport is false
Date: Mon, 15 Jan 2024 22:18:04 +0000
Message-ID: <280431.c1892823255@nixpkgs.nixlore.dev>
In-Reply-To: <280431@nixpkgs.nixlore.dev>
References: <280431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280431#issuecomment-1892823255
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC there are some packages that try using CUDA at runtime and fall back on CPU. Admittedly I don't remember who's doing this (maybe blender or something like that?), or if they're source builds.

But I'm not opposed to marking a source-built package broken if there's no reasonable way the build would succeed without `cudaSupport`. In that case I guess @SomeoneSerge 's question stands: "why accept a `cudaSupport` argument if they have no other reasonable configuration?"
