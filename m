From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalist: init at 1.0.0-unstable-2024-05-28
Date: Sat, 08 Jun 2024 23:49:59 +0000
Message-ID: <318324.rc1632133848@nixpkgs.nixlore.dev>
In-Reply-To: <318324.rc1632130493@nixpkgs.nixlore.dev>
References: <318324@nixpkgs.nixlore.dev> <318324.rc1632130493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318324#discussion_r1632133848
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journalist/go.sum b/pkgs/by-name/jo/journalist/go.sum

There are some mistakes in the upstream go.sum file that this file fixes.

```
       >        github.com/swaggo/swag: missing go.sum entry for module providing package github.com/swaggo/swag (imported by github.com/mrusme/journalist/docs); to add:
```
