From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 25 Feb 2024 14:01:42 +0000
Message-ID: <291353.c1962950930@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#issuecomment-1962950930
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ thank you for the comment.

I myself didnt know this until recently, but nixpkgs can work with any systemd files, the problematic settings are jusy overriden in the module. For the execstart there is a bit of a weird syntax to override it, but thats how its done in other places.
ExecStart = [ "" "something else" ] is an example of a systemd override
