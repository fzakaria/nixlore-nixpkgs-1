From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.9.29 -> 0.9.31
Date: Thu, 28 Mar 2024 23:55:38 +0000
Message-ID: <299789.c2026336882@nixpkgs.nixlore.dev>
In-Reply-To: <299789@nixpkgs.nixlore.dev>
References: <299789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299789#issuecomment-2026336882
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look! Much appreciated.

> The 5001+ rebuilds aren't great, but not sure anything can be done about that.

I found that very surprising given the scope of the update and the fact that I find so few references to `cargo-c` in-tree (just `libimagequant`, `libdovi`, and `rav1e`). I don't have any theories for why it's happening. Do you? :laughing:
