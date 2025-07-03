From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.vault-agent: Omitting template generates invalid configuration file
Date: Thu, 03 Jul 2025 14:34:45 +0000
Message-ID: <420208.c3032506657@nixpkgs.nixlore.dev>
In-Reply-To: <420208@nixpkgs.nixlore.dev>
References: <420208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420208#issuecomment-3032506657
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd vote for the last option, omitting `template` from the free form option entirely.
It's part of the `settings` object and documented by hashicorp, so having an explicitly named option is redundant.
