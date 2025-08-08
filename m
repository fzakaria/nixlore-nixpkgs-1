From: "highjeans" <highjeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 08 Aug 2025 13:58:32 +0000
Message-ID: <414522.c3168013378@nixpkgs.nixlore.dev>
In-Reply-To: <414522@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#issuecomment-3168013378
X-GitHub-Login: highjeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this, @highjeans!
> 
> 
> 
> Following [v1.11.3](https://github.com/inngest/inngest/releases/tag/v1.11.3) (and inngest/inngest#2785), we may no longer need the `prePatch`.
> 

Yes, later today I will be updating the PR to not use postPatch.

> 
> Could I also be added as a maintainer? https://github.com/NixOS/nixpkgs/pull/430097/commits/5fd01e39e5a759626707da31e0526f0bc6a492a1 is the right details. 🙂 
> 

I'll also add you to maintainer list.

> 
> Will this also allow automatic updates like `nix-update-script`?

I think so since `passthru.updateScript` is used for automatic updates right?
The script is needed so that both the dev ui `pnpmDeps` has and the has of src needs to be updated, and `nix-update-script` can't do that on its own.
