From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencc: use system rapidjson to fix gcc 14 error
Date: Tue, 24 Sep 2024 18:26:20 +0000
Message-ID: <344004.c2372005935@nixpkgs.nixlore.dev>
In-Reply-To: <344004@nixpkgs.nixlore.dev>
References: <344004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344004#issuecomment-2372005935
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some basic test:

```console
> ./result/bin/opencc --version
Open Chinese Convert (OpenCC) Command Line Tool
Version: 1.1.8

> echo "圖像" | ./result/bin/opencc -c s2twp.json
影像
```
