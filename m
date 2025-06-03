From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 10:47:59 +0000
Message-ID: <379731.c2934651926@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2934651926
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seahorse does seem to set it behind an option though... See [nixos/modules/programs/seahorse.nix](https://github.com/NixOS/nixpkgs/blob/642aca4199e417dd83ffcfff6f8394e735577219/nixos/modules/programs/seahorse.nix#L28).
> 
> Yeah, we [should not be doing that](https://gitlab.gnome.org/GNOME/seahorse/-/issues/352#note_1513231). Hence why I created the GCR agent.
> 
> But yeah, that is orthogonal to this PR.

Alright, so we leave it like this and just wait until we get your ssh helper upstreamed then? This PR is already large enough as is anyway.
