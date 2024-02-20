From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Tue, 20 Feb 2024 14:35:10 +0000
Message-ID: <287506.c1954347392@nixpkgs.nixlore.dev>
In-Reply-To: <287506@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#issuecomment-1954347392
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that's a good point, maybe it should be possible to acknowledge/silence certain warnings, but this is something that should be fixed at a larger scale. cc @infinisil @roberth for that.

I tried in https://github.com/NixOS/nixpkgs/pull/97023, but it had to be reverted. There's also some links to related issues/PRs there.
