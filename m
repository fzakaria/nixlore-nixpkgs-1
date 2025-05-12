From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: add *bin files
Date: Mon, 12 May 2025 21:07:17 +0000
Message-ID: <405024.c2874081449@nixpkgs.nixlore.dev>
In-Reply-To: <405024@nixpkgs.nixlore.dev>
References: <405024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405024#issuecomment-2874081449
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Code is ok, but i'm not sure if that bins are really necessary. It's extra weight of 124KB which is fine if you can prove importance of this fake bins

they exist for some `quic` options, and to prevent using `0x00000000`
and yes - this is helpful for `zapret` functionality; and used in quite a lot of presets
