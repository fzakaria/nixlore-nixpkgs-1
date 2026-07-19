From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errormessage in CI is not very helpful when trying to use an alias
Date: Sun, 19 Jul 2026 14:39:44 +0000
Message-ID: <264453.c5016125632@nixpkgs.nixlore.dev>
In-Reply-To: <264453@nixpkgs.nixlore.dev>
References: <264453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264453#issuecomment-5016125632
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the ideal solution is to somehow set `config.allowAliases = false` by default when working on nixpkgs in a local checkout, but not for downstream consumers. This could be done with e.g. direnv via an environment variable.
