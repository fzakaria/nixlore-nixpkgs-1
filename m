From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: switch elfutils in for abandoned libelf
Date: Thu, 29 Feb 2024 16:47:31 +0000
Message-ID: <292250.c1971546224@nixpkgs.nixlore.dev>
In-Reply-To: <292250@nixpkgs.nixlore.dev>
References: <292250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292250#issuecomment-1971546224
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin will likely never touch any of the libelf code.

Absolutely. I want to see that it builds successfully, so that it's not blocked on that. Sadly, I ran into #284056 and never got to mesa overnight.
