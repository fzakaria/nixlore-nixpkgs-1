From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sun, 28 Apr 2024 13:54:34 +0000
Message-ID: <286184.c2081491944@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#issuecomment-2081491944
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `services.dovecot2.sieve.extensions = ["foo" "bar" "baz"];` -> `services.dovecot2.pluginSettings.sieve_extensions = ["+foo" "+bar" "+baz"];`.
