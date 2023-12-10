From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Sun, 10 Dec 2023 12:14:24 +0000
Message-ID: <270558.c1848947910@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1848947910
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't have numbers for hydra.nixos.org just for emacs packages. We'd have to stop building everything else and start building just those (for some time).

Hm, would it be possible to do a rebuild of all emacs packages (i.e. no-op change in emacsPackages builder) when there's relatively little else going on?  
That way we could take end time - start time and divide by the amount of builds to get a rather good idea how many emacs package builds/s hydra can do.
