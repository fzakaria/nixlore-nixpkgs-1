From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Wed, 12 Jun 2024 21:43:25 +0000
Message-ID: <271663.c2163952802@nixpkgs.nixlore.dev>
In-Reply-To: <271663@nixpkgs.nixlore.dev>
References: <271663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271663#issuecomment-2163952802
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Always add the `PROMPT` option to the generated extlinux.conf with default value set to `true` but allowing to disable the prompt completely.

That's what the changes implement, but what is the rationale behind the change? Is there a change of behaviour desired? Is this fixing a bug?
