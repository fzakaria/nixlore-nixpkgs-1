From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 07 Aug 2024 05:33:43 +0000
Message-ID: <286496.c2272652865@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#issuecomment-2272652865
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please try to understand yourself and fix the CI errors before pushing new revisions to the PR.
> 
> I think I understand myself, what I don't understand is how to run the CI locally.

What do you mean by understand yourself? :) Running ofborg locally is a bit non-trivial, see [this](https://github.com/NixOS/ofborg?tab=readme-ov-file#how-does-ofborg-call-nix-instantiate). Running the `pkgs/by-name` check is easier, and usually it spots most issues that ofborg would have spotted, but much faster. See:

https://github.com/NixOS/nixpkgs/blob/716fcced479ce995c5918b388bc07d4cc67341d2/pkgs/by-name/README.md?plain=1#L111-L120

> If you'd prefer I turned this back to a draft, let me know.

It won't make much of a difference, since such indicated severe CI errors should make people avoid merging this.

>  But I've been appreciative of the feedback I've received from pushing new commits to the PR.

You are welcome :).
