From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: `The SUID sandbox helper binary was found, but is not configured correctly.`
Date: Thu, 29 May 2025 20:47:07 +0000
Message-ID: <412023.c2920547221@nixpkgs.nixlore.dev>
In-Reply-To: <412023@nixpkgs.nixlore.dev>
References: <412023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412023#issuecomment-2920547221
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a bug, setuid isn't a thing in the nix store. You _may_ be able to use `security.wrappers` to configure this.
