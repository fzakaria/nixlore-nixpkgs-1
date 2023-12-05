From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 05 Dec 2023 20:26:20 +0000
Message-ID: <269551.c1841561069@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1841561069
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks. I still prefer the idea of putting a mini-doc in the error message to help people to quickly find the solution (e.g. if they don't have internet and forgot the name of the command `steam-run` to type, they can still continue to use their computer without booting another OS), and to provide better resilience to 404  errors… but I can understand that it is slightly easier to maintain. I just prefer to put the burden on the devs rather than on the user, but anyway, this is not so important. What matters is that this gets merged soon, I'm afraid now that it will stay forever in the state "waiting to write the nix.dev doc" ^^'

> Pretty much just the text from the error message, but on nix.dev.

> > 1. the small error message
>
> I don't think that should be part of nix.dev.

I'm lost now: aren't these two messages in contradiction? By small error message, I mean the ~10 lines message from the current PR, not a 4 pages documentation.

> Submitting them as a draft PR would be good as a first step, the docs team can then give feedback.

Good idea. I'll try to find some time at some points, and study the structure a bit more.
