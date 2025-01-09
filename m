From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: add passwordFile to structured SAE entries
Date: Thu, 09 Jan 2025 22:10:16 +0000
Message-ID: <365727.c2581336943@nixpkgs.nixlore.dev>
In-Reply-To: <365727@nixpkgs.nixlore.dev>
References: <365727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365727#issuecomment-2581336943
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your second commit message seems wrong, Also your logic for generating the line for each `saepasswordfile` entry seems wrong. Currently it generates a single line like this:
`sae_password=<Password1>sae_password=<Password2>sae_passwolrd<Password3>`
I have set the `vlan` option, which seems to be missing here.
