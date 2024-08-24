From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabfit-api: fix Rust 1.80.0 build regression
Date: Sat, 24 Aug 2024 18:52:20 +0000
Message-ID: <335472.c2308495021@nixpkgs.nixlore.dev>
In-Reply-To: <335472@nixpkgs.nixlore.dev>
References: <335472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335472#issuecomment-2308495021
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What command did you run to generate this lockfile?

I used this command:
```sh
cargo update time@0.3.26 --precise 0.3.36
# Note: 0.3.36 was the latest at the time of this PR
```
