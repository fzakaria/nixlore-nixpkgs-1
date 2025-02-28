From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hot-resize: init at 0.1.1
Date: Fri, 28 Feb 2025 15:28:59 +0000
Message-ID: <385815.c2690942942@nixpkgs.nixlore.dev>
In-Reply-To: <385815@nixpkgs.nixlore.dev>
References: <385815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385815#issuecomment-2690942942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on aarch64:
```
install: cannot stat 'target/x86_64-unknown-linux-gnu/release/hot-resize': No such file or directory
```
