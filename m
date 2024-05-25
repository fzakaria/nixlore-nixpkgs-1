From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixd: 2.1.2 -> 2.2.0
Date: Sat, 25 May 2024 14:42:22 +0000
Message-ID: <314596.r2079044733@nixpkgs.nixlore.dev>
In-Reply-To: <314596@nixpkgs.nixlore.dev>
References: <314596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314596#pullrequestreview-2079044733
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2.2.0 it is intend to build nixd in separated derivations with it's libraries (libnixf + libnixt), to reduce the closure size of `libnixf`, would you like to do this?
