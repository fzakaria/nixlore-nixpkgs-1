From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update hardened profile to new recommendations
Date: Thu, 08 Feb 2024 10:05:29 +0000
Message-ID: <275579.c1933741880@nixpkgs.nixlore.dev>
In-Reply-To: <275579@nixpkgs.nixlore.dev>
References: <275579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275579#issuecomment-1933741880
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CONFIG_ZERO_CALL_USED_REGS broke older hardened kernels that don't have that option.
