From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename nixfmt to nixfmt-classic
Date: Tue, 02 Apr 2024 20:36:20 +0000
Message-ID: <300468.c2033046573@nixpkgs.nixlore.dev>
In-Reply-To: <300468@nixpkgs.nixlore.dev>
References: <300468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300468#issuecomment-2033046573
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it OK to change the `override` interface?

Oh, we glossed over that. I personally am a big proponent of keeping the `.override` interface stable. @dasJ would you be okay with reverting and doing it with `nixfmt = nixfmt-classic;` instead to fix that?
