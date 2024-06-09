From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evebox: init at 0.17.2
Date: Sun, 09 Jun 2024 22:58:28 +0000
Message-ID: <313896.c2156834059@nixpkgs.nixlore.dev>
In-Reply-To: <313896@nixpkgs.nixlore.dev>
References: <313896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313896#issuecomment-2156834059
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you set `meta.broken = stdenv.isDarwin;`?
