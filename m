From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.0.1 -> 1.0.2
Date: Mon, 25 Mar 2024 19:58:31 +0000
Message-ID: <298918.c2018803726@nixpkgs.nixlore.dev>
In-Reply-To: <298918@nixpkgs.nixlore.dev>
References: <298918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298918#issuecomment-2018803726
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @domenkozar , why another copy of Cargo.lock file is needed in nixpkgs ?

I made a [PR](https://github.com/NixOS/nixpkgs/pull/298998) to replace `Cargo.lock` with `cargoHash`.
