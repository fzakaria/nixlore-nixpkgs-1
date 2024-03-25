From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Mon, 25 Mar 2024 02:02:17 +0000
Message-ID: <298451.r1956761569@nixpkgs.nixlore.dev>
In-Reply-To: <298451@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#pullrequestreview-1956761569
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, this looks great.

Result of `nixpkgs-review pr 298451` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- rocmPackages.hiprand
- rocmPackages.rocrand

I also ran the tests we build with `buildTests = true` and they pass as well.

Reviewed-by: mschwaig <mschwaig@users.noreply.github.com>
