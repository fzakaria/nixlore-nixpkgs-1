From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabinpkg: 0.10.1 -> 0.11.0, renamed from poac
Date: Wed, 22 Jan 2025 23:42:20 +0000
Message-ID: <371042.c2608491288@nixpkgs.nixlore.dev>
In-Reply-To: <371042@nixpkgs.nixlore.dev>
References: <371042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371042#issuecomment-2608491288
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Names in the nixpkgs top level namespace are generally first-come-first-serve, so it's not appropriate for you to evict another project using a name because you changed your project to that name.

Would you be okay with updating this PR to use the name `cabinpkg`?
