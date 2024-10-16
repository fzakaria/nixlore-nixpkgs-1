From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 1.117.0 -> 1.118.1
Date: Wed, 16 Oct 2024 17:41:40 +0000
Message-ID: <348890.c2417494504@nixpkgs.nixlore.dev>
In-Reply-To: <348890@nixpkgs.nixlore.dev>
References: <348890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348890#issuecomment-2417494504
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did people approve even though `immich-machine-learning` doesn't even build?

Borg was green even after you ran `ofborg build immich immich.passthru.tests` so I assumed it was good :eyes:

But I can now indeed confirm that pydantic was updated ^^
