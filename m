From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Fri, 05 Jul 2024 22:24:06 +0000
Message-ID: <324693.c2211469481@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2211469481
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be willing to cherry-pick the maintainers and `ocamlPackages.xenstore` commits to a separate PR and add me as reviewer?
> 
> Then we can try to merge bits and pieces of this so that only the gnarly stuff that I'm not comfortable with is left 😄

Hi @ulrikstrid! The OCaml stuff is now on #324913. Can I remove reviewers from this PR?
Also, @JulienMalka, the systemd-boot changes are on #324911.
