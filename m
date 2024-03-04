From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nomacs: 3.17.2287 -> 3.17.2295
Date: Mon, 04 Mar 2024 19:42:49 +0000
Message-ID: <292808.r1915200892@nixpkgs.nixlore.dev>
In-Reply-To: <292808@nixpkgs.nixlore.dev>
References: <292808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292808#pullrequestreview-1915200892
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on Darwin I see. It was working fine before: [x86_64-darwin](https://hydra.nixos.org/build/251312049), [aarch64-darwin](https://hydra.nixos.org/build/251312096). Seems related to the changes in outputs.
