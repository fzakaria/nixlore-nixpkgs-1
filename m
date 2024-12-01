From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: 6.0 -> 8.0
Date: Sun, 01 Dec 2024 14:49:35 +0000
Message-ID: <343429.c2509801307@nixpkgs.nixlore.dev>
In-Reply-To: <343429@nixpkgs.nixlore.dev>
References: <343429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343429#issuecomment-2509801307
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's now possible to get rid of the lock file using `useFetchCargoVendor` option. See https://github.com/NixOS/nixpkgs/pull/349360
