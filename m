From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg 2.4.3 -> 2.4.4
Date: Sun, 04 Feb 2024 13:50:36 +0000
Message-ID: <284778.c1925757262@nixpkgs.nixlore.dev>
In-Reply-To: <284778@nixpkgs.nixlore.dev>
References: <284778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284778#issuecomment-1925757262
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also apparently fixes a security vulnerability: 

"Smartcard generation keeps an unprotected backup key on disk"
https://gnupg.org/blog/20240125-smartcard-backup-key.html
