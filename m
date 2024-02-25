From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 25 Feb 2024 20:39:52 +0000
Message-ID: <291353.c1963054800@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#issuecomment-1963054800
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I've pushed a copy of the restic module and will test tonight.
In the meanwhile Let me know if you have comments.

@NobbZ I think I understand your point. If we do it with a patch though, we might have to recreate the patch when the systemd file gets updated. I'm not sure how do it with substituteInPlace, were you thinking of just removing that line from the original file ?
What you don't like from the [ "" approach is that it's a little obscure what is happening ?
