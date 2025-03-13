From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish
Date: Thu, 13 Mar 2025 12:11:07 +0000
Message-ID: <389377.c2721042457@nixpkgs.nixlore.dev>
In-Reply-To: <389377@nixpkgs.nixlore.dev>
References: <389377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389377#issuecomment-2721042457
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-ran the latest trunk-combined last night and it passed. Possibly a flaky test or a one-time issue with hydra. binfmt is unfortunately an unreliable way of testing package builds.

https://hydra.nixos.org/build/292291276

4.0.1 is released and submitted in #389486 so we'll get another look at this shortly.
