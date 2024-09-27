From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `nodePackages.rollup` failed to execute, NixOS 23.11
Date: Fri, 27 Sep 2024 16:37:33 +0000
Message-ID: <294183.c2379669165@nixpkgs.nixlore.dev>
In-Reply-To: <294183@nixpkgs.nixlore.dev>
References: <294183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294183#issuecomment-2379669165
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like rollup comes with a [Rust binary](https://github.com/rollup/rollup/tree/master/rust) that needs to be [wired up](https://github.com/rollup/rollup/blob/master/native.js)
