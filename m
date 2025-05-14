From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.186.8
Date: Wed, 14 May 2025 15:46:10 +0000
Message-ID: <407051.c2880727134@nixpkgs.nixlore.dev>
In-Reply-To: <407051@nixpkgs.nixlore.dev>
References: <407051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407051#issuecomment-2880727134
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's some weird stuff going on when I'm trying to build this in my Linux VM, I'm getting a panic at https://github.com/rust-secure-code/cargo-auditable/blob/ceb4475d237b0296a3ddb946e0337fb658743ccc/cargo-auditable/src/rustc_wrapper.rs#L109
> 
> which would indicate that the rustc command that cargo-auditable spawns is terminated by a signal

Might just be OOM? Currently building on x86_64-linux (no VM), let's see
