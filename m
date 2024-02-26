From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: add option for starman workers
Date: Mon, 26 Feb 2024 20:50:24 +0000
Message-ID: <291455.r1901967322@nixpkgs.nixlore.dev>
In-Reply-To: <291455@nixpkgs.nixlore.dev>
References: <291455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291455#pullrequestreview-1901967322
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we add assertions to the three new options so they're never 0 or that `minSpareServers` is less than `maxSpareServers`?
