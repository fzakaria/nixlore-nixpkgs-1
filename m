From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add juliusfreudenberger; teleport_15: 15.4.21 -> 15.4.26, teleport_16: 16.4.6 -> 16.4.14
Date: Fri, 31 Jan 2025 12:49:40 +0000
Message-ID: <376749.rc1937234247@nixpkgs.nixlore.dev>
In-Reply-To: <376749.patch.4b9484816d0a@nixpkgs.nixlore.dev>
References: <376749@nixpkgs.nixlore.dev> <376749.patch.4b9484816d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376749#discussion_r1937234247
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/16/Cargo.lock b/pkgs/servers/teleport/16/Cargo.lock

In this PR or a future one [`useFetchCargoVendor`](https://github.com/NixOS/nixpkgs/pull/364037/files) should let us remove `Cargo.lock` and avoid large diffs
