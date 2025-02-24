From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen: buffer overflows detected by FORTIFY_SOURCE, upstream dismissive
Date: Mon, 24 Feb 2025 20:04:54 +0000
Message-ID: <384835.c2679524372@nixpkgs.nixlore.dev>
In-Reply-To: <384835@nixpkgs.nixlore.dev>
References: <384835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384835#issuecomment-2679524372
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, the actual overflow wouldn't happen because upstream code checks the length to copy then uses `strncpy` as `strcpy`.
