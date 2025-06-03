From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 07:28:28 +0000
Message-ID: <379731.c2933886618@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2933886618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seahorse does seem to set it behind an option though... See [nixos/modules/programs/seahorse.nix](https://github.com/NixOS/nixpkgs/blob/642aca4199e417dd83ffcfff6f8394e735577219/nixos/modules/programs/seahorse.nix#L28).

Yeah, we [should not be doing that](https://gitlab.gnome.org/GNOME/seahorse/-/issues/352#note_1513231). Hence why I created the GCR agent.

But yeah, that is orthogonal to this PR.
