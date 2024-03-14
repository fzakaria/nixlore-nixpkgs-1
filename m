From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elisp updates
Date: Thu, 14 Mar 2024 10:43:13 +0000
Message-ID: <268477.c1997147862@nixpkgs.nixlore.dev>
In-Reply-To: <268477@nixpkgs.nixlore.dev>
References: <268477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268477#issuecomment-1997147862
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Remove the Elisp updates.
> > They mass-rebuild and therefore should go to Staging.
> 
> In that case this PR can be closed in favor of #295805 , what do you say?

Yes, it's even better. 
Tree-Sitter updates are useful for other users besides Emacs power users. They should not need to wait the Master-Staging merge.

About the `gleam-ts-mode`  that will be generated from Elisp updates, the best we can do is ... wait the merge between Staging and Master.
