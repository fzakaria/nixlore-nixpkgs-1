From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashrom-stable: fix build due to incompatibility with libgpiod v2 API
Date: Mon, 20 Nov 2023 03:06:25 +0000
Message-ID: <268584.c1818156318@nixpkgs.nixlore.dev>
In-Reply-To: <268584@nixpkgs.nixlore.dev>
References: <268584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268584#issuecomment-1818156318
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jiegec I added `libgpiod_1` and changed expressions using `overrideAttrs` to add 1.6.4 before fixing `flashrom-stable`.
