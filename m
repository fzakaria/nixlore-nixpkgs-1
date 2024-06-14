From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyanrip: only produces 0-length music
Date: Fri, 14 Jun 2024 14:53:15 +0000
Message-ID: <319821.c2168212873@nixpkgs.nixlore.dev>
In-Reply-To: <319821@nixpkgs.nixlore.dev>
References: <319821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319821#issuecomment-2168212873
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has been going on for months. For the longest time I assumed that this was a problem with how I was using it, and I just used something else, but this seems like an issue with the nixos build (since I assume that

I can't reproduce on nixpkgs `c92ba66dba45a8161b2c858307d4548b65fbcf67`. The files are empty initially (without using `-K`) but on completion, they're all there.
Does this happen on other distros?


> Confusingly @vs49688 is the maintainer. I'd encourage them to switch their nix maintainer username to their githubId. I had a similar issue myself. It's just easier all around to keep them both the same, and avoids random people being pinged unnecessarily.

No, it's my name.
