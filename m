From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Fri, 19 Jan 2024 20:25:22 +0000
Message-ID: <264552.c1901063894@nixpkgs.nixlore.dev>
In-Reply-To: <264552@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#issuecomment-1901063894
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello again!

I spent some time tinkering with this module, to make it more in style with [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). That includes putting most of the config into `settings`, and allowing for freeform settings. I've also added a small test, and marked you as the maintainer, hope that's okay with you?

It did come at the cost of setting some defaults that we discussed earlier not to set. But I think it should be fine, considering these are defaults provided by upstream.

Here's the patches: https://gist.github.com/h7x4/215f4d642ca0b0e67b91354f3b4ada4f
