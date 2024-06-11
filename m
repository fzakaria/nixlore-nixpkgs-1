From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Tue, 11 Jun 2024 15:13:25 +0000
Message-ID: <319047.r2110731534@nixpkgs.nixlore.dev>
In-Reply-To: <319047@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#pullrequestreview-2110731534
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Read through the Nix code carefully and built on x86_64-darwin x86_64-linux. Couple of in-no-way-blocking comments.

[ofBorg is unhappy](https://gist.github.com/GrahamcOfBorg/ba39f905102286c86bfa9cb02119ca46), though, due to `pkgs/development/libraries/libva/default.nix` on Darwin. (It's marked as unsupported, but it doesn't eval with this PR.)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
