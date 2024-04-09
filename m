From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Tue, 09 Apr 2024 20:37:01 +0000
Message-ID: <302862.c2046008034@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046008034
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we add a smoke test for the steam module? Since it's unfree, maybe we could override `programs.steam.package` with a fake one for tests.
