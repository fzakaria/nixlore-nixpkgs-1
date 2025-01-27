From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on RISC-V (RV64GC)
Date: Mon, 27 Jan 2025 23:19:34 +0000
Message-ID: <374456.c2617109201@nixpkgs.nixlore.dev>
In-Reply-To: <374456@nixpkgs.nixlore.dev>
References: <374456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374456#issuecomment-2617109201
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 Here is a current native build log for nodejs-slim_22 on staging. Albeit with vendor-specific `xthead` extensions in `hostPlatform.gcc.arch`: https://gist.github.com/skeuchel/60cf252ef249c460d899117a10e89984
