From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Mon, 12 Aug 2024 23:51:19 +0000
Message-ID: <334243.c2285088708@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2285088708
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin I have a draft fork/patch using feature flags instead of relying on runtime `sw_vers`  [flake here](https://github.com/alexandru0-dev/kanata-flake)

(I can also make kanata use my fork but I wanted minimal changes)

This is a draft as ideally it should be upstreamed and so collaboration with maintainers are needed
