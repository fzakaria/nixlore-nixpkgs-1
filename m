From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Tue, 08 Oct 2024 14:00:34 +0000
Message-ID: <347284.c2399940390@nixpkgs.nixlore.dev>
In-Reply-To: <347284@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#issuecomment-2399940390
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --check` complains and it's due to some lock file pnpm creates, not sure if those can be solved. pnpm during build add fields `prunedAt` and `storeDir` to `node_modules/.modules.yaml` and those change from build to build.
