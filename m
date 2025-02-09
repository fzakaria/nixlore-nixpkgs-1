From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 09 Feb 2025 10:59:14 +0000
Message-ID: <355847.c2646176319@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2646176319
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, you are suggesting to eval both the PR branch and the target branch in the PR's job. Eval already takes a lot of resources right now, and this would double the resources needed. Using the already evaluated results from the target branch does speed up CI and save resources significantly, **if** the target run succeeded.
