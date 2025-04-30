From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: pre-commit has an undeclared dependency on Git
Date: Wed, 30 Apr 2025 07:57:34 +0000
Message-ID: <402113.c2841135091@nixpkgs.nixlore.dev>
In-Reply-To: <402113@nixpkgs.nixlore.dev>
References: <402113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402113#issuecomment-2841135091
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, adding `gitMinimal` to a system that already has `git` installed (= almost all developer systems) adds 50 MB to the installation size.

Ah, that makes sense. I was only considering the use of pre-commit on a per-project basis; IME those tend to pull in `gitMinimal` independent of pre-commit for some part of the CI/CD pipeline.
