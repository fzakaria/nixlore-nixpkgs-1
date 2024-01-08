From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Mon, 08 Jan 2024 22:08:14 +0000
Message-ID: <278498.c1881898654@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1881898654
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @shard77 . @OPNA2608 I tested and committed. It seems to work. I just don't understand the EditorConfig error. I don't see any newline at the end of the file. The error is:
```
pkgs/by-name/by/bytecode-viewer/package.nix:
	Wrong line endings or new final newline
```
