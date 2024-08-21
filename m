From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:05:37 +0000
Message-ID: <328849.r2249351985@nixpkgs.nixlore.dev>
In-Reply-To: <328849@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#pullrequestreview-2249351985
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GitHub doesn't recognize the way you have written your Fixes statement. It should be written

Fixes https://github.com/NixOS/nixpkgs/issues/324073

This PR was clearly written before the nixfmt check was added. Please rebase on master, and fix any formatting that nixfmt highlights.

All of these should be supported by `nix-update-script`. I highly recommend you make use of it: https://ryantm.github.io/nixpkgs/stdenv/stdenv/#var-passthru-updateScript
