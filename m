From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Sat, 30 Mar 2024 00:16:05 +0000
Message-ID: <299451.c2027838640@nixpkgs.nixlore.dev>
In-Reply-To: <299451@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#issuecomment-2027838640
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason for not building from source?

also, if you are going to include a prebuilt binary, please set [`meta.sourceProvenance`](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance) appropriately.
