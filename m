From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.jaxlib: shouldn't force symlinkJoins into RUNPATH
Date: Tue, 02 Jul 2024 04:14:01 +0000
Message-ID: <323619.c2201865585@nixpkgs.nixlore.dev>
In-Reply-To: <323619@nixpkgs.nixlore.dev>
References: <323619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323619#issuecomment-2201865585
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because they reference potentially unused dependencies, preventing their garbage collection and pulling them into images.

But doesn't that apply to any use of split `cudaPackages`? Why is `symlinkJoin` at fault?
