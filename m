From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: make version and source overridable
Date: Mon, 10 Mar 2025 16:03:11 +0000
Message-ID: <388715.c2711089923@nixpkgs.nixlore.dev>
In-Reply-To: <388715@nixpkgs.nixlore.dev>
References: <388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388715#issuecomment-2711089923
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a scientfic software, petsc can be very customizable. see 
https://gitlab.com/petsc/petsc/-/tree/main/config/examples?ref_type=heads

And some software might depend on a legacy version of petsc, see
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pf/pflotran/package.nix#L67

I think it takes more advantage to make petsc as overridable as possible.
