From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: enable Windows builds
Date: Thu, 24 Oct 2024 20:01:09 +0000
Message-ID: <350819.c2436236377@nixpkgs.nixlore.dev>
In-Reply-To: <350819@nixpkgs.nixlore.dev>
References: <350819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350819#issuecomment-2436236377
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #351010 but that fix still doesn't enable the default pyhthon 3.12 package to build, so this package would need to pull python311 specifically for Windows targets.
