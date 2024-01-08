From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rar: 6.21 -> 6.24
Date: Mon, 08 Jan 2024 15:03:05 +0000
Message-ID: <279608.c1881182911@nixpkgs.nixlore.dev>
In-Reply-To: <279608@nixpkgs.nixlore.dev>
References: <279608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279608#issuecomment-1881182911
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch latest version:
```bash
curl https://www.rarlab.com/download.htm | grep '/rar' | grep -v -e 'b[0-9]*' | grep tar.gz | sed 's;.*-\([0-9]\)\([0-9]*\)\.tar\.gz.*;\1.\2;' | uniq
```
![image](https://github.com/NixOS/nixpkgs/assets/15693688/76203802-2c71-4339-b02a-e8b4f85e02cb)

And `update-source-version` from `pkgs.common-updater-scripts` can simplify this hash change process.
