From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: NAUTILUS_4_EXTENSION_DIR not set when core-utilities.enable = false;
Date: Thu, 30 Jan 2025 23:27:42 +0000
Message-ID: <378139.c2625924805@nixpkgs.nixlore.dev>
In-Reply-To: <378139@nixpkgs.nixlore.dev>
References: <378139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378139#issuecomment-2625924805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`environment.pathsToLink` being redundant is a side effect of https://github.com/NixOS/nixpkgs/issues/47173. Eventually, we want to remove `/share` from there, and then it would stop working.

We will want to create a Nautilus module https://github.com/NixOS/nixpkgs/pull/319535 but there are still some unclear things to decide.
