From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: do not run auth service under root
Date: Tue, 30 Jan 2024 12:33:03 +0000
Message-ID: <284816.c1916747055@nixpkgs.nixlore.dev>
In-Reply-To: <284816@nixpkgs.nixlore.dev>
References: <284816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284816#issuecomment-1916747055
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the password shouldn't be only readable by root? I'm also using a static password file but owned by dovecot2 (the default user auth service runs under)
