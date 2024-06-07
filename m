From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Fri, 07 Jun 2024 08:59:59 +0000
Message-ID: <305586.c2154404148@nixpkgs.nixlore.dev>
In-Reply-To: <305586@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#issuecomment-2154404148
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here it is: a03085b16eaefdbcafc7925ecc9ee558b15ce1c4
```
❯ git bisect good
a03085b16eaefdbcafc7925ecc9ee558b15ce1c4 is the first bad commit
commit a03085b16eaefdbcafc7925ecc9ee558b15ce1c4
Author: Fabian Affolter <redacted>
Date:   Fri May 24 22:57:40 2024 +0200

    python311Packages.llama-index-embeddings-openai: 0.1.9 -> 0.1.10

 .../python-modules/llama-index-embeddings-openai/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
~/
```
