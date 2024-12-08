From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 12:16:52 +0000
Message-ID: <362481.c2525696310@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2525696310
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp I've applied your patch. Changed the message a little bit to provide further instructions as I thought the message was a little confusing. On another note, I'd like to add a basic VM test but I'm not exactly sure if we can actually *expect* eval failures via assertion.

Not with a VM test afaik, but there are eval tests, in `lib/` for instance. I'm not sure if we have this set up for general nixos modules though.
