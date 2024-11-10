From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File set library tracking issue and feature requests
Date: Sun, 10 Nov 2024 08:45:57 +0000
Message-ID: <266356.c2466643728@nixpkgs.nixlore.dev>
In-Reply-To: <266356@nixpkgs.nixlore.dev>
References: <266356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266356#issuecomment-2466643728
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know how sometimes apps reveal the commit hash from which they were built in the UI? I don't actually need this feature, but it's existing, and I'm trying to refactor to build using Nix. Anyway, I'm not sure how to obtain it within the sandbox in pure evaluation. I couldn't find such a utility specifically for that, nor did `lib.fileset.unions [./foo ./.git/HEAD ./.git/refs/heads]` succeed. Is there no way around the exclusion of `.git` using `lib.fileset`?
