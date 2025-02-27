From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: add IPC Cmd
Date: Thu, 27 Feb 2025 13:01:50 +0000
Message-ID: <385490.c2687899589@nixpkgs.nixlore.dev>
In-Reply-To: <385490@nixpkgs.nixlore.dev>
References: <385490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385490#issuecomment-2687899589
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, `IPC::Cmd` is a core module shipped with `perl`. So unless you need the newest version, you don't need to package it.

```
$ corelist IPC::Cmd                                                                     

Data for 2024-06-04
IPC::Cmd was first released with perl v5.9.5
```
