From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buck2: crashes on aarch64 with a 16k page size
Date: Tue, 15 Oct 2024 07:06:35 +0000
Message-ID: <348698.c2413065520@nixpkgs.nixlore.dev>
In-Reply-To: <348698@nixpkgs.nixlore.dev>
References: <348698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348698#issuecomment-2413065520
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There also seems to be a environment variable called `JEMALLOC_SYS_WITH_LG_PAGE` which can be set to 16 🤔  Maybe buck2 can be rebuilt with this set.
