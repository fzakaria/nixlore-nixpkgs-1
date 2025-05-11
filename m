From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link to breaking changes Discourse thread in PR template
Date: Sun, 11 May 2025 19:09:19 +0000
Message-ID: <406213.rc2083597673@nixpkgs.nixlore.dev>
In-Reply-To: <406213.patch.8efea139d7b3@nixpkgs.nixlore.dev>
References: <406213@nixpkgs.nixlore.dev> <406213.patch.8efea139d7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406213#discussion_r2083597673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -29,6 +29,7 @@ For new packages please briefly describe the package or provide a link to its ho
>    - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>    - [ ] (Module updates) Added a release notes entry if the change is significant
>    - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
> +- [ ] Posted to [Breaking Changes Announcement thread](https://discourse.nixos.org/t/17574) if the change might cause breakage

This is a checklist of things to do **before** merge, aka for the contributor opening the PR, making it ready for review.

Having it in this list could be confusing and lead to people posting in that thread before the breaking change is even merged.

Posting to this thread seems more like something that you'd want the committer to do after they merge it. Not sure where the right place for that is.
