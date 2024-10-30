From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: update docker and podman anchor on CUDA section
Date: Wed, 30 Oct 2024 13:27:16 +0000
Message-ID: <352365.c2447154758@nixpkgs.nixlore.dev>
In-Reply-To: <352365@nixpkgs.nixlore.dev>
References: <352365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352365#issuecomment-2447154758
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As promised I'll check how to improve the implementation with a proper closure support.

I forget if I mentioned but it's a similar problem in `nix-required-mounts` (it's using `exportReferencesGraph` but it could be still more general than that) and we should probably write a more abstract tool solving both tasks so we can test it better...
