From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spectrwm: refresh
Date: Sun, 01 Jun 2025 08:07:47 +0000
Message-ID: <412860.c2926780061@nixpkgs.nixlore.dev>
In-Reply-To: <412860@nixpkgs.nixlore.dev>
References: <412860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412860#issuecomment-2926780061
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One note tho: I want to replace this monstrosity https://github.com/NixOS/nixpkgs/blob/483cf0f894791e4eca589fabba9b265955a327de/pkgs/by-name/sp/spectrwm/package.nix#L39-L43 with `sourceRoot`, but Nix gives me a permission error:
```
source root is /nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux
chmod: changing permissions of '/nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux': Operation not permitted
chmod: changing permissions of '/nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux/Makefile': Operation not permitted
chmod: changing permissions of '/nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux/baraction.sh': Operation not permitted
chmod: changing permissions of '/nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux/queue_compat.h': Operation not permitted
chmod: changing permissions of '/nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux/tree.h': Operation not permitted
chmod: changing permissions of '/nix/store/8gbkidrnrvlv96bw5xjyplhlp4jvg4zl-source/linux/util.h': Operation not permitted
```
