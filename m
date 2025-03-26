From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: fix broken search suggestion in default config
Date: Wed, 26 Mar 2025 01:42:40 +0000
Message-ID: <378797.c2753032092@nixpkgs.nixlore.dev>
In-Reply-To: <378797@nixpkgs.nixlore.dev>
References: <378797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378797#issuecomment-2753032092
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the installer test do not actually use the output of `nixos-generate-config`, I also could not identify another dedicated test for this purpose.

Anyways, `nixos-generate-config` from the modified `nixos-install-tools` package correctly prints the modified comment. So realistically, it should be totally fine to merge this. :+1: 

I am really curious if there is some other way that the default configuration is meant to be tested. :thinking:

EDIT: I know this leads to `search.nixos.org` being recommended twice in the default config file, but I don't see this as a harmful kind of redundancy.
