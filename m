From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 09 Apr 2024 15:48:41 +0000
Message-ID: <301350.c2045529602@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2045529602
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Has a name that reflects its main use case.** The name I initially chose, `substituteAttrs`, didn't hit this mark. Perhaps `substituteInPatch` might.

I don't think it should be named for its main use case, but rather for what it does. It doesn't do anything specific to patching, so I don't think `substituteInPatch` is a good name, I'm in favor of keeping it as `substituteAttrs`.
