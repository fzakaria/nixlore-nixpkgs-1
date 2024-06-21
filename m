From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Fri, 21 Jun 2024 20:48:54 +0000
Message-ID: <298509.c2183436921@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2183436921
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically you're rewritting a `caddy` derivation without `meta` attributes... and you're complaining that it's throwing a missing `meta.mainProgram` warning?
