From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Thu, 13 Mar 2025 18:07:50 +0000
Message-ID: <385908.c2722291499@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2722291499
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you should create a new platform with `newlib-nano` as libc in `lib/systems/examples.nix`
