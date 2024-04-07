From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 261 -> 263
Date: Sun, 07 Apr 2024 13:34:16 +0000
Message-ID: <300021.c2041473837@nixpkgs.nixlore.dev>
In-Reply-To: <300021@nixpkgs.nixlore.dev>
References: <300021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300021#issuecomment-2041473837
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be due to 6ee4b8c8bf815567f7d0fa131576d2b8c0a18167, as the failing test uses a DSA key. Opened PR to fix: https://github.com/NixOS/nixpkgs/pull/302348
