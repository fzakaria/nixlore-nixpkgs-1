From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.1.7 -> 1.1.8
Date: Mon, 29 Jul 2024 05:16:16 +0000
Message-ID: <330767.r2203948594@nixpkgs.nixlore.dev>
In-Reply-To: <330767@nixpkgs.nixlore.dev>
References: <330767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330767#pullrequestreview-2203948594
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran nixpkgs-review, reviewed the binaries, looks good

```
$ ./results/opencc/bin/opencc --version

Open Chinese Convert (OpenCC) Command Line Tool
Version: 1.1.8

$ echo "圖像" | ./results/opencc/bin/opencc -c s2twp.json
影像
```

Reviewed-by: sifmelcara <sifmelcara@users.noreply.github.com>
