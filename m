From: "mcanouil" <mcanouil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Wed, 23 Oct 2024 08:24:10 +0000
Message-ID: <349444.c2431274962@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2431274962
X-GitHub-Login: mcanouil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment about Nix ecosystem!

I totally understand the dependency tree issue. That's also why Quarto has a "slow" dependency update policy (at most once per release). This means Quarto will almost always be behind Nix hence the source of many issues for Nix users using Quarto.


Disclaimer: I'm not one of the maintainers of Quarto CLI, only collaborating on the project.
