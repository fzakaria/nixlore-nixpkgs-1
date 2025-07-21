From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Mon, 21 Jul 2025 00:59:07 +0000
Message-ID: <414658.c3094972478@nixpkgs.nixlore.dev>
In-Reply-To: <414658@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658#issuecomment-3094972478
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some aliases (e.g. `clangXXStdenv`) are intended to be kept indefinitely as alternative names, so I imagine a warning would be undesirable for them. Would this be a problem for those aliases?

<s>Also, some aliases are not for derivations, but rather for functions. (e.g. `runCommandNoCC`, `system`). So `lib.warnOnInstantiate` won't work for them.</s> Never mind, I missed line 219.
