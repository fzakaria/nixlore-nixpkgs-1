From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use vim instead of nano
Date: Fri, 15 Mar 2024 08:56:11 +0000
Message-ID: <296088.c1999201610@nixpkgs.nixlore.dev>
In-Reply-To: <296088@nixpkgs.nixlore.dev>
References: <296088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296088#issuecomment-1999201610
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not emacs then? Or the new and shiny helix?

I'd say that pushing for a modal editor in such a use case is a non-starter to me. If you dislike nano and want to provide a better default that's fine, there are many similar alternatives. (I personally use `micro` for that purpose for example and am very happy with it.) At the same time, please also vet the chosen alternative for binary and closure size—since it is going to be installed on *every single system* by default, it should not be bloated.
