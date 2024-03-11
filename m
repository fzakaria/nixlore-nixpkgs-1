From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Mon, 11 Mar 2024 15:41:02 +0000
Message-ID: <286184.c1988747309@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#issuecomment-1988747309
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it now and appears to work! Turns out the `default = null;` is still required for making evaluation happy. Also added some more docs on `pluginSettings`, otherwise no changes compared to yesterday.
