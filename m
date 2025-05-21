From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prismlauncher`: segfault on launch
Date: Wed, 21 May 2025 18:19:10 +0000
Message-ID: <399800.c2898843029@nixpkgs.nixlore.dev>
In-Reply-To: <399800@nixpkgs.nixlore.dev>
References: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800#issuecomment-2898843029
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we don't have full debug symbols, perhaps the output of `coredumpctl debug` could be useful.
