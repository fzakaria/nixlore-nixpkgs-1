From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Fri, 08 Dec 2023 05:37:02 +0000
Message-ID: <272083.rc1419944676@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1419944676
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,69 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +
> +### Make one PR for each change
> +
> +Don't have multiple changes in one PR, instead split it up into multiple ones.
> +
> +This keeps the conversation focused and has a higher chance of getting merged.
> +
> +### Name the interface appropriately

This section feels a bit arbitrary. I agree that naming is important, but I'm having a hard time to figure out if a name is good or bad, only based on this information.

Providing examples of good and bad names accompanied with explanations, or links to similar functional libraries (maybe hoogle or elm?) might be a good addition. Or maybe recommend people to read through earlier PRs tagged with https://github.com/NixOS/nixpkgs/labels/6.topic:%20lib, to see the name discussions there and get a feeling for it?
