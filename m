From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 07:19:21 +0000
Message-ID: <379731.c2933858743@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2933858743
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gcr4-ssh-askpass` is internal tool, not meant to be used as `SSH_ASKPASS`, same like the one shipped with Seahorse. 


Seahorse does seem to set it behind an option though... See [nixos/modules/programs/seahorse.nix](https://github.com/NixOS/nixpkgs/blob/642aca4199e417dd83ffcfff6f8394e735577219/nixos/modules/programs/seahorse.nix#L28).

> You would need something like [openssh/openssh-portable#400](https://github.com/openssh/openssh-portable/pull/400)

Oh, this would be even better actually. But considering it's not yet merged, we can perhaps add it after we merge this (or do we want to wait on it?)
