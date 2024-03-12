From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Tue, 12 Mar 2024 10:02:16 +0000
Message-ID: <295234.c1991241441@nixpkgs.nixlore.dev>
In-Reply-To: <295234@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234#issuecomment-1991241441
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`RUSTFLAGS = "--cfg tokio_unstable";` is also needed.
