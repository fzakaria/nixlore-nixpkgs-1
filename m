From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 18:44:49 +0000
Message-ID: <330300.c2254225159@nixpkgs.nixlore.dev>
In-Reply-To: <330300@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#issuecomment-2254225159
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless there is clear, documented guidance on how this kind of parameter should be named.

The best I could find on Web:

https://autotools.info/autoconf/arguments.html

> 
> The arguments starting with --enable- prefix are usually used to enable features of the program. They usually add or remove dependencies only if they are needed for that particular feature being enabled or disabled. 
> 
> The arguments starting with --with- prefix are usually used to add or remove dependencies on external projects. These might add or remove features from the project. 
> 
> Environment variables that are used by the configure script should also be declared as arguments; their use will be explained below in detail.
