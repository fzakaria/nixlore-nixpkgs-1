From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Mon, 17 Jun 2024 17:22:09 +0000
Message-ID: <313005.c2173941770@nixpkgs.nixlore.dev>
In-Reply-To: <313005@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#issuecomment-2173941770
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested on master, and it's broken in the sandbox, but builds with `--no-sandbox`.

@DontEatOreo in your example above you were using `azure-functions-core-tool` without the 's'.

I think it's just: https://github.com/NixOS/nix/issues/4119
