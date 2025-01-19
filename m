From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Sun, 19 Jan 2025 03:24:18 +0000
Message-ID: <371942.c2600576969@nixpkgs.nixlore.dev>
In-Reply-To: <371942@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#issuecomment-2600576969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! So my approach was correct but `npmConfigHook` is run in `postPatch`.
I asked immich to update their version of `node-addon-api` in `package-lock.json`: https://github.com/immich-app/immich/pull/15438
