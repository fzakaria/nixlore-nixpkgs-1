From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdt-language-server: move to `pkgs/by-name`, set `passthru.updateScript`
Date: Fri, 12 Jan 2024 17:13:03 +0000
Message-ID: <280251.c1889670358@nixpkgs.nixlore.dev>
In-Reply-To: <280251@nixpkgs.nixlore.dev>
References: <280251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280251#issuecomment-1889670358
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @eclairevoyant, there is another PR that @huantianad opened - #279285

I think this is probably the better approach since it will reduce maintenance in the long term by using the official startup script.

What are your thoughts? Feel free to comment on the other PR as well.
