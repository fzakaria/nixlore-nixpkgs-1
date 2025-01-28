From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: repeatable treewides
Date: Tue, 28 Jan 2025 13:42:26 +0000
Message-ID: <346453.c2619042314@nixpkgs.nixlore.dev>
In-Reply-To: <346453@nixpkgs.nixlore.dev>
References: <346453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346453#issuecomment-2619042314
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This strikes me more as a dep-bump _chore_ than treewide janitor work.

It's funny you should say that. To those without the taste to tell the difference, janitorial work is indeed a chore, and the word "repeatable" just emphasizes that. 🙂 

I'm happy to follow your lead in whatever organizational scheme makes sense to you, including minimizing these comments and going about other sorts of work in this specific issue.

If action is to be taken, bumping this dependency on (say) a weekly schedule through a GitHub action which opened a PR would make sense to me. We do something like that in [nixpkgs-vet](https://github.com/NixOS/nixpkgs-vet):

- https://github.com/NixOS/nixpkgs-vet/blob/main/.github/workflows/update.yml
- https://github.com/NixOS/nixpkgs-vet/blob/main/default.nix#L78-L154

But I currently don't have the stomach for working through the GitHub actions universe to do this for Nixpkgs, so it's just a finger pointing to the horizon at the moment.
