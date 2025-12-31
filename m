From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unbound: settings attrset has too strict type
Date: Wed, 31 Dec 2025 11:48:01 +0000
Message-ID: <380734.c3702049649@nixpkgs.nixlore.dev>
In-Reply-To: <380734@nixpkgs.nixlore.dev>
References: <380734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380734#issuecomment-3702049649
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I got that as well. Just move the rpz section one block outside. Maybe the unbound settings type is still too strict, but not because of the RPZ part.
