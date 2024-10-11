From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Fri, 11 Oct 2024 06:27:59 +0000
Message-ID: <341831.c2406639300@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#issuecomment-2406639300
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the Hydra commit should go in its own PR

All right, I'll create another PR.

> It’s also not totally clear to me where the allowUnfree and inHydra settings are coming from. The rest of the PR LGTM.

It was already in the default `nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }`.
