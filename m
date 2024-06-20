From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: prefer 'umask' over 'chmod'
Date: Thu, 20 Jun 2024 18:06:07 +0000
Message-ID: <312516.r2131063284@nixpkgs.nixlore.dev>
In-Reply-To: <312516@nixpkgs.nixlore.dev>
References: <312516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312516#pullrequestreview-2131063284
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

0o600 xor 0o177 = 0o777
:heavy_check_mark:

Reviewed-by: roberth <roberth@users.noreply.github.com>
