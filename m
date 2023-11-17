From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Fri, 17 Nov 2023 15:19:15 +0000
Message-ID: <266995.c1816619585@nixpkgs.nixlore.dev>
In-Reply-To: <266995@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#issuecomment-1816619585
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone tested this on darwin before merging? It seems that some flags are not recognized by Clang in #267209.
