From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: 5.5.9 -> 5.5.10
Date: Sun, 02 Mar 2025 21:36:58 +0000
Message-ID: <385002.c2692919996@nixpkgs.nixlore.dev>
In-Reply-To: <385002@nixpkgs.nixlore.dev>
References: <385002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385002#issuecomment-2692919996
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the entrypoint in /bin sets LD_LIBRARY_PATH properly then LDD won't pick up on that
