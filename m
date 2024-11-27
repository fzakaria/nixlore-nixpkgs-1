From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: disable sysprof feature on FreeBSD
Date: Wed, 27 Nov 2024 01:42:03 +0000
Message-ID: <356762.c2502457310@nixpkgs.nixlore.dev>
In-Reply-To: <356762@nixpkgs.nixlore.dev>
References: <356762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356762#issuecomment-2502457310
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged this as-is to unlock other things, but it would be good to have an `withSysprof` variable for these two to indicate what it going on.
