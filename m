From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 3.4.1 -> 3.4.2
Date: Fri, 17 Nov 2023 18:43:20 +0000
Message-ID: <267963.c1816916350@nixpkgs.nixlore.dev>
In-Reply-To: <267963@nixpkgs.nixlore.dev>
References: <267963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267963#issuecomment-1816916350
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`8f69705`](https://github.com/NixOS/nixpkgs/pull/267963/commits/8f69705dba34cc2f52b9a6d492f48a5d4134853a) builds and runs fine on `x86_64-linux`.
`programs.sway.wrapperFeatures.gtk` is `false`. File -> Open and export/import via FFmpeg is tested.
