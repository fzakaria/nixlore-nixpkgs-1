From: "kmdtaufik" <kmdtaufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zen: init at 1.0.1-a.19, zen-specific: init at 1.0.1-a.19, maintainers: add kmdtaufik
Date: Tue, 19 Nov 2024 03:46:49 +0000
Message-ID: <356646.c2484647291@nixpkgs.nixlore.dev>
In-Reply-To: <356646@nixpkgs.nixlore.dev>
References: <356646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356646#issuecomment-2484647291
X-GitHub-Login: kmdtaufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other PR is done and just needs to be merged so Hydra can begin caching binaries. It also supports `aarch64-linux` which Zen does not provide binaries for.

It would be better to have it built from source, but while I was searching I couldn't find any PR for zen, so I built this and put it on PR :)


Off-topic : why is ofborg checking it for Darwin
