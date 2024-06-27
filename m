From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makejinja: 2.6.0 -> 2.6.1
Date: Thu, 27 Jun 2024 10:26:03 +0000
Message-ID: <322864.r2144956283@nixpkgs.nixlore.dev>
In-Reply-To: <322864@nixpkgs.nixlore.dev>
References: <322864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322864#pullrequestreview-2144956283
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Running the following works as expected on `x86_64-darwin`:

`nix run github:r-ryantm/nixpkgs/0783260bed864891154379119ae207cea16a36ee#makejinja -- --help`

v2.6.1 only updates some dependencies due to a security issue with pdoc, so this change looks good to me!

Reviewed-by: mirkolenz <mirkolenz@users.noreply.github.com>
