From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.1.8 -> 1.1.9
Date: Sat, 26 Oct 2024 21:23:43 +0000
Message-ID: <349223.r2397358196@nixpkgs.nixlore.dev>
In-Reply-To: <349223@nixpkgs.nixlore.dev>
References: <349223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349223#pullrequestreview-2397358196
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, it works

```
$ echo "圖像" | ./result/bin/opencc -c s2twp.json
影像
```

Reviewed-by: sifmelcara <sifmelcara@users.noreply.github.com>
