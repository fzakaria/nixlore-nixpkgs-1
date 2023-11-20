From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Mon, 20 Nov 2023 14:32:32 +0000
Message-ID: <268552.c1819177988@nixpkgs.nixlore.dev>
In-Reply-To: <268552@nixpkgs.nixlore.dev>
References: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552#issuecomment-1819177988
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--depth 1`

That's your culprit. You should clone a full copy of nixpkgs, including the history, if you're going to work on it locally.
