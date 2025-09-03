From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Wed, 03 Sep 2025 05:31:22 +0000
Message-ID: <385637.c3247741117@nixpkgs.nixlore.dev>
In-Reply-To: <385637@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#issuecomment-3247741117
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minor note that this caused a breaking change for prior working config, at least for one iteration of the channel between these two PRs

    error: The option `services.paperless.domain' was accessed but has no value defined. Try setting the option.

So this option is now apparently needed even if not using the new nginx wrapper/support.  I just set it to null as per above.
