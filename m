From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] niri: 0.1.9 -> 0.1.10
Date: Sun, 10 Nov 2024 19:27:36 +0000
Message-ID: <355047.c2466855794@nixpkgs.nixlore.dev>
In-Reply-To: <355047@nixpkgs.nixlore.dev>
References: <355047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355047#issuecomment-2466855794
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version `0.1.10` introduces [dinit units](https://github.com/YaLTeR/niri/tree/main/resources/dinit) in the resources directory. We should install these when the `withDinit` parameter is set to true.
