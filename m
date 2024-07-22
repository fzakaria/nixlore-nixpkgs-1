From: "pcarrin2" <pcarrin2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: extraCreateArgs (and other args) are broken
Date: Mon, 22 Jul 2024 05:32:59 +0000
Message-ID: <323262.c2242123068@nixpkgs.nixlore.dev>
In-Reply-To: <323262@nixpkgs.nixlore.dev>
References: <323262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323262#issuecomment-2242123068
X-GitHub-Login: pcarrin2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue with setting extraArgs. A crappy workaround could be to process the arguments in the bash script, removing the literal single quotes around them. But it seems like the root of the problem is upstream with how the systemd service is created.
