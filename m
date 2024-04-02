From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Tue, 02 Apr 2024 23:51:44 +0000
Message-ID: <297434.c2033294525@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2033294525
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, that's too bad. I like having a package set as small as possible, so I'll keep an eye out for that to be possible with ly and wayland. I'm pretty happy with tuigreet at the moment, so I'll keep using that for now.
>
> Regarding the PR: I still think you should add the xserver requirement somewhere, either in documentation or in the module itself (with a clear comment on why it's necessary).

PR #291913 is working on the seperation. We can wait for that and update this pr with the new display-manager module.
