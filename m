From: "pladypus" <pladypus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Fri, 21 Jun 2024 23:31:31 +0000
Message-ID: <320649.c2183579646@nixpkgs.nixlore.dev>
In-Reply-To: <320649@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#issuecomment-2183579646
X-GitHub-Login: pladypus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've applied `nixfmt` but I'm not seeing any changes to the file to push out.
> 
> It's a blank space at line 3976, at end of line.
> 
> > pkgs/applications/editors/vscode/extensions/default.nix

Not sure if this is a bug in `nixfmt` but looks like it doesn't remove a trailing blank space in `''` text.
