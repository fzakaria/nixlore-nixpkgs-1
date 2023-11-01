From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser is broken on some systems if vulkan support is enabled
Date: Wed, 01 Nov 2023 14:14:40 +0000
Message-ID: <264668.c1789032145@nixpkgs.nixlore.dev>
In-Reply-To: <264668@nixpkgs.nixlore.dev>
References: <264668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264668#issuecomment-1789032145
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue if using `amdvlk`, but seems to work fine with `radv`. Running a 5700xt.

I'd say `enableVulkan` should default to `false`? Otherwise lots of people will have broken setups (as I did).
