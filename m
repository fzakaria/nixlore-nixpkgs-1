From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mir: Fix tests
Date: Wed, 08 May 2024 14:24:12 +0000
Message-ID: <310091.r2045830629@nixpkgs.nixlore.dev>
In-Reply-To: <310091@nixpkgs.nixlore.dev>
References: <310091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310091#pullrequestreview-2045830629
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

2 version mismatches:
❌ pkg-config module miral exists and has version 4.0.0 when 2.15.0 was expected
❌ pkg-config module miroil exists and has version 3.0.0 when 2.15.0 was expected
https://logs.ofborg.org/?key=nixos/nixpkgs.310091&attempt_id=f267fb0c-d7cf-4beb-b2bd-1a22e34654bd

(though it is not the responsibility of this pr）

Reviewed-by: wineee <wineee@users.noreply.github.com>
