From: "pladypus" <pladypus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Fri, 21 Jun 2024 23:23:07 +0000
Message-ID: <320649.c2183574409@nixpkgs.nixlore.dev>
In-Reply-To: <320649@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#issuecomment-2183574409
X-GitHub-Login: pladypus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @superherointj I see the editor config test failed. Is there a README describing how to setup my editor?
> 
> > pkgs/applications/editors/vscode/extensions/default.nix:
> > 3976: Trailing whitespace
> 
> Use `nixfmt`in this file. Will fix it.

I've applied `nixfmt` but I'm not seeing any changes to the file to push out.
