From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vid-stab: unstable-2022-05-30 -> 1.1.1-unstable-2024-06-15, and other enhancements
Date: Sun, 08 Sep 2024 04:12:43 +0000
Message-ID: <340433.c2336538845@nixpkgs.nixlore.dev>
In-Reply-To: <340433@nixpkgs.nixlore.dev>
References: <340433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340433#issuecomment-2336538845
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cannot open input file transforms.trf`, did you run the first pass:

```
ffmpeg -i input_shaky.mp4 -vf vidstabdetect -f null -
```

, which will generate the `transforms.trf` file?
