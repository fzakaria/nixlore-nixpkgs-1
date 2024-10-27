From: "mcanouil" <mcanouil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Sun, 27 Oct 2024 17:36:00 +0000
Message-ID: <349444.c2440111487@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2440111487
X-GitHub-Login: mcanouil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without dependency pinning, the package will only "work" by chance. It's fundamentally broken.

NixOS users using this custom build of Quarto are unlikely to have a great experience and will very likely face issues everytime there is a Deno, Pandoc, etc. update.

I'm commenting as a user and collaborator on the Quarto project but still not a maintainer.
