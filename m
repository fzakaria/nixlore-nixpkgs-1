From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsclite: 2.0.3 -> 2.1.0
Date: Fri, 03 May 2024 20:37:18 +0000
Message-ID: <303809.c2093729205@nixpkgs.nixlore.dev>
In-Reply-To: <303809@nixpkgs.nixlore.dev>
References: <303809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303809#issuecomment-2093729205
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new [`LIBPCSCLITE_DELEGATE`](https://blog.apdu.fr/posts/2024/04/how-to-use-libpcsclite_delegate/) feature is causing failures while loading pcsclite.
