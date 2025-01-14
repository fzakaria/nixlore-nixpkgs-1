From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] seafile-server: 11.0.12 -> 12.0.7
Date: Tue, 14 Jan 2025 17:34:57 +0000
Message-ID: <369550.c2590661761@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550#issuecomment-2590661761
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not running into this (even rebased onto [2f6a15c](https://github.com/NixOS/nixpkgs/commit/2f6a15c5a32e6759b2e9a79c7f094223ce65fa79)), could you send a log please?
> 
> for `/by-name/se/seahub` https://paste.rs/obJ0u.txt

This is for an older `libsearpc`, the one on `nixos-unstable` is fixed. I'll try to get it backported.
#373788
