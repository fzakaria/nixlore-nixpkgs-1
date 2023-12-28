From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrap go from source
Date: Thu, 28 Dec 2023 05:52:19 +0000
Message-ID: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go is pretty easy to bootstrap. Currently there are 2 paths to bootstrap it. One is building it with gccgo which is currently used for musl target. Another one is bootstraping it from go 1.4, then go 1.17.3.

Go has switched to [x - 2](https://github.com/golang/go/issues/54265). Currently gccgo supports go 1.18 so when go 1.12 is released the path becomes gccgo -> go 1.20 -> go 1.22. But it's expected that gccgo will also be updated and the path won't be too long.

Could we bootstrap go from source? Is there any other concen?

See related discussion in https://github.com/NixOS/nixpkgs/pull/207681.

@NixOS/golang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277244
