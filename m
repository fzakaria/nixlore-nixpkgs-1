From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 16:49:42 +0000
Message-ID: <416719.c2972868655@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972868655
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scheduled runs also have the ability to create an artifact, which is a mapping of all files to all owners. This could have a well-known name and be used on old PRs, because the old PR does not necessarily reflect the new ownership or maintainer.
