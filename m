From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/README.md: add guideline to link to nixos tests from packages
Date: Wed, 25 Sep 2024 19:01:26 +0000
Message-ID: <334450.c2374928420@nixpkgs.nixlore.dev>
In-Reply-To: <334450@nixpkgs.nixlore.dev>
References: <334450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334450#issuecomment-2374928420
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so it's okay at the surface level in terms of contributor docs, but I have a meta issue with the cyclic dependency on NixOS facilities. This is of course not the place to discuss it, but for context why I wish we reconsidered how we organise the code: https://discourse.nixos.org/t/how-do-i-know-when-to-enable-a-module-vs-installing-the-package/52604/4

Not blocking the change, just taking this opportunity to raise awareness.
