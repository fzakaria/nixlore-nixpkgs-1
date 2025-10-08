From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Wed, 08 Oct 2025 15:32:19 +0000
Message-ID: <410741.c3382128940@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3382128940
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think most LLM users care about efficacy as much as they care about the lowered effort. We should probably advertise existing tooling like https://github.com/nix-community/nix-init that creates package expressions with said low effort but still at least gets the users familiar with contribution guidelines.

And if they can't understand how to work with the `nix-init` output, even after reviewing https://nix.dev/tutorials/callpackage and https://wiki.nixos.org/wiki/Nixpkgs/Contributing, then they are probably not ready to contribute. LLMs are not appropriate for nixpkgs.
