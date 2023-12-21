From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernels 2023-12-20
Date: Thu, 21 Dec 2023 02:17:39 +0000
Message-ID: <275670.c1865382114@nixpkgs.nixlore.dev>
In-Reply-To: <275670@nixpkgs.nixlore.dev>
References: <275670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275670#issuecomment-1865382114
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

missing previous backport:
```
++<<<<<<< HEAD
 +        "version": "5.15.142",
 +        "hash": "sha256:0xjn16b02f8d6c0m8vrbmk85kdyfy8m46s80rnkb0nnwfx9cjxld"
++||||||| parent of e0dabff327fb (linux_5_15: 5.15.143 -> 5.15.144)
++        "version": "5.15.143",
++        "hash": "sha256:00lyv7zsj97mkg9i7dkb1a6km22mnr0qr687d9zz4ckjq1pb2sq9"
++=======
+         "version": "5.15.144",
+         "hash": "sha256:0fsv18q64q17ad7mq818wfhb11dax4bdvbvqyk5ilxyfmypsylzh"
++>>>>>>> e0dabff327fb (linux_5_15: 5.15.143 -> 5.15.144)
      },
      "5.10": {
```
