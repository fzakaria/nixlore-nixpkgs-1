From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: avoid restarts and reload whenever possible
Date: Sun, 27 Oct 2024 12:45:20 +0000
Message-ID: <349604.c2440001738@nixpkgs.nixlore.dev>
In-Reply-To: <349604@nixpkgs.nixlore.dev>
References: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604#issuecomment-2440001738
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I manage to make nginx cleanly reload for package updates and config (as well as certificate) changes, but restart for all other cases, is there any reason to keep `enableReload` configurable? So are there any plausible cases where nginx is supposed to *restart* in these cases as well?
