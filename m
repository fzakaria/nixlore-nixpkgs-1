From: "NiklasVousten" <NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Thu, 26 Sep 2024 20:20:01 +0000
Message-ID: <341598.c2377859770@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2377859770
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need

Alright

> You have to remove DynamicUser and set User & Group for them to be actually used

Apparently I forgot to copy it from my local test.

> This should work with DynamicUser without adding user and group manually:

Would it be cleaner to add the `SupplementaryGroups` as an extra option? So if a user uses the nix options search it will be directly presented to him. It will be in the documentation so there is a source to fix this issue, but maybe its nicer to have it neatly packaged, if changes would happen to the service.

nice work in spotting the missing `.settings.`
