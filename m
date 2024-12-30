From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_9: 9.15.1 -> 9.15.2
Date: Mon, 30 Dec 2024 10:27:42 +0000
Message-ID: <368577.c2565293051@nixpkgs.nixlore.dev>
In-Reply-To: <368577@nixpkgs.nixlore.dev>
References: <368577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368577#issuecomment-2565293051
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> webcord-vencord seems to be building in current master, could your branch be out of date? (Or, alternatively, could the failure be pnpm related?)

Looks like it was related to a failure in `heroic` (https://hydra.nixos.org/build/282880752) which failed due to `electron_31` which recently got fixed by https://github.com/NixOS/nixpkgs/pull/368966
