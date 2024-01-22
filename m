From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Mon, 22 Jan 2024 09:59:23 +0000
Message-ID: <279426.c1903638332@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1903638332
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i see -- couldn't you patch the desktop file to use `Exec=insync start --no-daemon` ? and isn't the output available via journalctl? maybe not. given that this is using desktop stuff i am not qualified to be doing this review anyway.
