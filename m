From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 30 May 2025 11:21:37 +0000
Message-ID: <379731.c2922100458@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2922100458
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please rebase.
> 
> > I don't think it's semantically correct to put it in `gnome-keyring`
> 
> right, could you add a note to gnome-keyring module's enable option that for SSH functionality we should use this option?

What would this look like? Do we want to use `mkRenamedOptionModule`, and alias it to our new gcr module?

EDIT: Nevermind, I misread and thought you were referencing the `programs.ssh` module.
