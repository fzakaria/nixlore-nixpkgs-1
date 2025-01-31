From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.eliom: 11.1.0 -> 11.1.1
Date: Fri, 31 Jan 2025 21:56:15 +0000
Message-ID: <364812.c2628466417@nixpkgs.nixlore.dev>
In-Reply-To: <364812@nixpkgs.nixlore.dev>
References: <364812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364812#issuecomment-2628466417
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You must look deeper into nested package sets (aka recurse) to spot rebuilds (eliom, ocsigen-toolkit, ocsigen-start).
