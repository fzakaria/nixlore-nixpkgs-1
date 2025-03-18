From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: implement panic-on-fail interpreterless
Date: Tue, 18 Mar 2025 11:08:17 +0000
Message-ID: <390698.c2732760312@nixpkgs.nixlore.dev>
In-Reply-To: <390698@nixpkgs.nixlore.dev>
References: <390698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390698#issuecomment-2732760312
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, there are other script-based services in systemd initrd.

Yes that's true. This one was the easiest to fix because it does not require writing a new program. I think @WilliButz is working on replacing the other `script` uses with a Rust program.
