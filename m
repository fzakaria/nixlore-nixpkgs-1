From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jotta-cli: missing run_jottad command
Date: Tue, 02 Apr 2024 14:54:21 +0000
Message-ID: <300063.c2032272709@nixpkgs.nixlore.dev>
In-Reply-To: <300063@nixpkgs.nixlore.dev>
References: <300063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300063#issuecomment-2032272709
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After installing the jotta-cli package it is not possible to start the application because the required run_jottad command is not available.

The application can be started like this:
```
$ jottad &
$ jotta-cli <command>
```
