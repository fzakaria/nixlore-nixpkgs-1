From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blender
Date: Mon, 30 Dec 2024 21:34:49 +0000
Message-ID: <369456.c2565938671@nixpkgs.nixlore.dev>
In-Reply-To: <369456@nixpkgs.nixlore.dev>
References: <369456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369456#issuecomment-2565938671
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might have misunderstood…I also seem to not know…

No, you’re fine. My guess is lucasew just missed the log as it was collapsed (but doing that is fine too). Thanks for testing the PR.

> There is no a top-level package for Blender with CUDA, only with ROCM so the build failure is not in hydra.

Hydra wouldn’t build it anyway afaik as CUDA is unfree.
