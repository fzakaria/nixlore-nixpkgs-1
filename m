From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Use consistent naming and types
Date: Fri, 27 Oct 2023 07:52:07 +0000
Message-ID: <263718.c1782463178@nixpkgs.nixlore.dev>
In-Reply-To: <263718@nixpkgs.nixlore.dev>
References: <263718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263718#issuecomment-1782463178
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renaming the variable `last` to `last_try` indeed increases comprehensibility.

However, please do not use `_last_try` instead of `_`. The point of naming the variable `_` in all functions where it is not used is telling "we have to define it to meet the interface but we don't use it so it doesn't get a name".
