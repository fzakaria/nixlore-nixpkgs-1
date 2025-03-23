From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix cargo-about 0.7 compatibility
Date: Sun, 23 Mar 2025 10:51:50 +0000
Message-ID: <392319.c2746143468@nixpkgs.nixlore.dev>
In-Reply-To: <392319@nixpkgs.nixlore.dev>
References: <392319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392319#issuecomment-2746143468
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on darwin: https://paste.glepage.com/raw/otter-dog-tiger
> 
> ```
> thread 'main' panicked at cargo-auditable/src/target_info.rs:11:29:
> Failed to invoke rustc; make sure it's in $PATH and that 'aarch64-apple-darwin' is a valid target triple
> ```

That sounds unrelated, but I'll have a look
