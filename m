From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Sat, 18 Jan 2025 01:21:15 +0000
Message-ID: <371942.c2599448591@nixpkgs.nixlore.dev>
In-Reply-To: <371942@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#issuecomment-2599448591
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, one issue seems to be that `npmConfigHook` already tries to install sharp which fails because the `package-lock.json` pins an old version of `node-addon-api`.
