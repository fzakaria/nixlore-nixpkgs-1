From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: pre-commit has an undeclared dependency on Git
Date: Wed, 30 Apr 2025 07:05:44 +0000
Message-ID: <402113.c2841013851@nixpkgs.nixlore.dev>
In-Reply-To: <402113@nixpkgs.nixlore.dev>
References: <402113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402113#issuecomment-2841013851
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, adding `gitMinimal` to a system that already has `git` installed (= almost all developer systems) adds 50 MB to the installation size.

(We would also need to decide whether the wrapper prefers its own `git` or the default `git` on the PATH, but that is not super important in this case.)
