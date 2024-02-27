From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: add guide for packaging shell scripts with dependencies
Date: Tue, 27 Feb 2024 22:39:12 +0000
Message-ID: <291667.c1967795901@nixpkgs.nixlore.dev>
In-Reply-To: <291667@nixpkgs.nixlore.dev>
References: <291667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291667#issuecomment-1967795901
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using something like patching or wrapProgram or writeShellApplication (as applicable) is more well-defined, easier to understand, and is better documented. Even after asking around, I've not found a good use case for resholve yet.
