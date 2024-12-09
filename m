From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 05:05:22 +0000
Message-ID: <360893.c2526900864@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526900864
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `hipcc` is broken per-se, it's just that NixOS seperates the device libs and `hipcc` into two separate packages.

Afaict, all that's needed is to somehow pass `--rocm-device-lib-path` through to the JIT. Looking through the code it's not obvious to me how to do that.
