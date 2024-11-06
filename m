From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: explain *why* uids/gids shouldn't be above "399"
Date: Wed, 06 Nov 2024 07:02:36 +0000
Message-ID: <353954.c2458856594@nixpkgs.nixlore.dev>
In-Reply-To: <353954@nixpkgs.nixlore.dev>
References: <353954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353954#issuecomment-2458856594
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Completely unrelated, but I think we're running out of IDs for services. Curious to know if there is plan for it.

The plan is to just stop using static ids. Most services don't really need them, some can even use `DynamicUser`. I think the list keeps growing because contributors are curgo culting previous PRs adding a new module.
