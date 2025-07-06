From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Sun, 06 Jul 2025 04:32:15 +0000
Message-ID: <419149.c3040824035@nixpkgs.nixlore.dev>
In-Reply-To: <419149@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#issuecomment-3040824035
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I add `-no-empty`? It seems like it might be useful. As suggested by @rnhmjoj
