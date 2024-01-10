From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add libGL
Date: Wed, 10 Jan 2024 19:31:17 +0000
Message-ID: <278514.c1885575809@nixpkgs.nixlore.dev>
In-Reply-To: <278514@nixpkgs.nixlore.dev>
References: <278514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278514#issuecomment-1885575809
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then please set `meta.sourceProvenance = with sourceTypes; [ binaryBytecode ];`
