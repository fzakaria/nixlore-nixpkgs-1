From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb-cxx: init at 0.7.2
Date: Thu, 22 Feb 2024 23:35:11 +0000
Message-ID: <283265.c1960513798@nixpkgs.nixlore.dev>
In-Reply-To: <283265@nixpkgs.nixlore.dev>
References: <283265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283265#issuecomment-1960513798
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argh -- compiling using gcc 13 now but [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.283265&attempt_id=6ad96987-642c-4f71-955c-c4c85e8b068a) with the same error. I'd report the error upstream given it from a glance it appears a write outside of the allocated buffer.
