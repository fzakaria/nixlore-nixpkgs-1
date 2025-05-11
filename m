From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link to breaking changes Discourse thread in PR template
Date: Sun, 11 May 2025 19:36:56 +0000
Message-ID: <406213.rc2083602995@nixpkgs.nixlore.dev>
In-Reply-To: <406213.rc2083597673@nixpkgs.nixlore.dev>
References: <406213@nixpkgs.nixlore.dev> <406213.rc2083597673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406213#discussion_r2083602995
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -29,6 +29,7 @@ For new packages please briefly describe the package or provide a link to its ho
>    - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>    - [ ] (Module updates) Added a release notes entry if the change is significant
>    - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
> +- [ ] Posted to [Breaking Changes Announcement thread](https://discourse.nixos.org/t/17574) if the change might cause breakage

> Having it in this list could be confusing and lead to people posting in that thread before the breaking change is even merged.

That is in fact the original intent of the thread! From the first post:

> - If you run on unstable and want to know in advance when something is about to break, subscribe to this thread.
> - If you have a breaking PR, give people enough time to react to it before merging.

But it's a fair point that it's not wise to do so until you're sure that the change _will_ be merged.
