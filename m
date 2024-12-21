From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: Could not load OpenSSL
Date: Sat, 21 Dec 2024 22:18:36 +0000
Message-ID: <336736.c2558254934@nixpkgs.nixlore.dev>
In-Reply-To: <336736@nixpkgs.nixlore.dev>
References: <336736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336736#issuecomment-2558254934
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by deleting `~/.local/share/gem`.
