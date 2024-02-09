From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update hardened profile to new recommendations
Date: Fri, 09 Feb 2024 12:02:28 +0000
Message-ID: <275579.c1935807107@nixpkgs.nixlore.dev>
In-Reply-To: <275579@nixpkgs.nixlore.dev>
References: <275579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275579#issuecomment-1935807107
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CONFIG_ZERO_CALL_USED_REGS broke older hardened kernels that don't have that option.

oh. we can add a rule for that. do you know which versions broke?
