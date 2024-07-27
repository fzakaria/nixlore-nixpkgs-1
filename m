From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsm: 0.17.0 -> 0.17.2, fix paths and deps by wrapping the binaries
Date: Sat, 27 Jul 2024 06:43:24 +0000
Message-ID: <330245.c2253840490@nixpkgs.nixlore.dev>
In-Reply-To: <330245@nixpkgs.nixlore.dev>
References: <330245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330245#issuecomment-2253840490
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thank you very much for the changes!

> I have thought about this before and I was thinking of using config.programs.hyprland.package (as people like to override the options, like using from a flake) as the inputs but as you pointed out that is not enough and might still point to "different" package.

Yeah, that's sadly not the way to go :/ 

> I will wait for you to make the PR.

If we exclude the "package" injection in this PR, I believe that it could/should still be merged. :+1:

Depending on the final solution in the module, we might be able to drop the patch in the future, but it definitely doesn't hurt.

But by PR you are referring to a PR for the NixOS module?

> Sorry, I did not know about your patches and your work when "initing" uwsm package. I'll add you as a co-maintainer here (was waiting for bit of a response on your side).

Sorry about the maintainer comment, there was no way of knowing if I wanted to be added or not. Thanks for adding me :+1:
