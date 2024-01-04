From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildUBoot: specify absolute path of dtc, fix building u-boot 2023.10+
Date: Thu, 04 Jan 2024 20:05:43 +0000
Message-ID: <277997.c1877692220@nixpkgs.nixlore.dev>
In-Reply-To: <277997@nixpkgs.nixlore.dev>
References: <277997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277997#issuecomment-1877692220
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please order [dtc: set meta.mainProgram](https://github.com/NixOS/nixpkgs/pull/277997/commits/948f4717b1539a6c90203dc226dadf32da81c3b9) first, since the other commit depends on it.
