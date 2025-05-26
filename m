From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Mon, 26 May 2025 22:13:33 +0000
Message-ID: <368598.c2910697226@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2910697226
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did basic testing under both `aarch64-linux` and `aarch64-darwin`:
```
nix build .#temurin-bin-25ea
nix profile install .#temurin-bin-25ea
```
And
```
<path>/java hello.java
```
on each, with the JEP 512 `hello.java` program, I listed above.
