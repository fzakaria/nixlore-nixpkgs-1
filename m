From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.95.1 -> 1.96.1
Date: Sun, 26 Nov 2023 22:15:05 +0000
Message-ID: <270264.c1826912504@nixpkgs.nixlore.dev>
In-Reply-To: <270264@nixpkgs.nixlore.dev>
References: <270264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270264#issuecomment-1826912504
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test should be failing due to the now enforced tls certificate check in synapse cli tools (at least this was the case on my last attempt)
