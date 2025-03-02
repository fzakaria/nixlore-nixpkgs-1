From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 21:15:34 +0000
Message-ID: <385636.c2692911615@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692911615
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would not caching this on Hydra help? Compilation time was around 20seconds on a 8C Zen2 processor.

Hydra is well suited to handle huge derivations, no need to worry about that.
