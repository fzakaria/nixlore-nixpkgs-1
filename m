From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 04 Jan 2026 19:33:17 +0000
Message-ID: <300512.c3708360735@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-3708360735
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that `libarchive` is building fine till commit [cb54c88](https://github.com/NixOS/nixpkgs/commit/cb54c881c62b4d040276162b1fa2255f7334a0ee) but fails after that, the commit that is merged after this on `nixos-unstable` is [df85b79](https://github.com/NixOS/nixpkgs/commit/df85b79651fbbe0c3ef2c3a766e0e359c00872b6).

This is confusing -- commit cb54c88 is for bmake? And bmake is not in the build time closure of libarchive?
