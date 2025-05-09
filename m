From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: 1.3.0 -> 3.1.0
Date: Fri, 09 May 2025 01:18:22 +0000
Message-ID: <389393.c2864828840@nixpkgs.nixlore.dev>
In-Reply-To: <389393@nixpkgs.nixlore.dev>
References: <389393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389393#issuecomment-2864828840
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inlined an override for xeus-zmq 1.x in the [xeus-cling file](https://github.com/NixOS/nixpkgs/pull/389393/files#diff-e92ee88322af2b0a1890bcee5c9fe7a6d5e838e094bcc6b53b211ced02e6157b). Seemed cleaner. It's the only place with a direct reference to xeus-zmq.

I can't *entirely* check that xeus-cling compiles on my machine (I'm on a Mac), but with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`, it runs exactly as well as it did directly importing `xeus-zmq_1x`: the compile starts and seems to recognize the dependency.

Also ran the formatter.
