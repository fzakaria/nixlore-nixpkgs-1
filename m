From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monado: Add missing package in `buildInputs` and alphabetize
Date: Fri, 22 Mar 2024 23:37:59 +0000
Message-ID: <298083.c2016142224@nixpkgs.nixlore.dev>
In-Reply-To: <298083@nixpkgs.nixlore.dev>
References: <298083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298083#issuecomment-2016142224
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak ready for re-review

- `cjson` is not where it should be in function inputs
- `wayland-protocols` and `wayland-scanners` are swapped in `buildInputs`
- `SDL2` is not sorted in neither function inputs and `buildInputs`

Also when you are done with these changes, please squash all commits into a single one

Thanks!
