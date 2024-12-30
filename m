From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Mon, 30 Dec 2024 02:18:09 +0000
Message-ID: <355847.c2564958021@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2564958021
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `This PR is is targeting a channel branch` action fails even when the target branch was corrected:
> https://github.com/NixOS/nixpkgs/actions/runs/12534682843/job/34956016297?pr=369067

Couldn't this be solved by using GitHub branch protection rules/rulesets instead of a workflow?
Having to run a whole CI pipeline just to check that it's not - pointing to a branch seems really overkill when we could configure a rule to point to `nixos-*` and `nixpkgs-*` and then create a bot account that can bypass those rules for the automated merges.
