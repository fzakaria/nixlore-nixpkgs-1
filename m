From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookletimposer: remove + maintainer email address update
Date: Tue, 02 Jan 2024 00:01:41 +0000
Message-ID: <278100.c1873533497@nixpkgs.nixlore.dev>
In-Reply-To: <278100@nixpkgs.nixlore.dev>
References: <278100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278100#issuecomment-1873533497
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the NixOS package maintainer, I recommend deleting the BookletImposer package

This sounds like you're saying that you're the NixOS maintainer of bookletimposer but you're not in the list of maintainers:
```nix
maintainers = with lib.maintainers; [ afontain ];
```
and you've never changed the `pkgs/applications/office/bookletimposer/default.nix` file before so what do you mean by what you said?

That question aside, I think removing this package is reasonable.
