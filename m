From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Tue, 12 Mar 2024 10:11:10 +0000
Message-ID: <295234.c1991259474@nixpkgs.nixlore.dev>
In-Reply-To: <295234@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234#issuecomment-1991259474
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `RUSTFLAGS = "--cfg tokio_unstable";` is also needed.

I tried add 
```
RUSTFLAGS = "--cfg tokio_unstable";
RUSTC_BOOTSTRAP = 1;
```

and there seems no change.
