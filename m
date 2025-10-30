From: "miskatul-anwar" <miskatul-anwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing gmenu and gtop library gnome extension problem
Date: Thu, 30 Oct 2025 03:12:48 +0000
Message-ID: <325497.c3465953737@nixpkgs.nixlore.dev>
In-Reply-To: <325497@nixpkgs.nixlore.dev>
References: <325497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325497#issuecomment-3465953737
X-GitHub-Login: miskatul-anwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I’m experiencing the same issue:**

It seems the `GMenu` typelib is missing or not being detected, which breaks the gnome arc menu extension

 ```
  Requiring GMenu, version none: Typelib file for namespace 'GMenu' (any version) not found
 ```
Has anyone been able to solve this or found a working workaround?
