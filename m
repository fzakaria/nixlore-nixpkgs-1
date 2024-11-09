From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{consonance,yowsup}: fix build; refactor
Date: Sat, 09 Nov 2024 07:35:19 +0000
Message-ID: <354690.c2466098262@nixpkgs.nixlore.dev>
In-Reply-To: <354690@nixpkgs.nixlore.dev>
References: <354690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354690#issuecomment-2466098262
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yowsup` seems to have the same protobuf issue as `consonance`.

```bash
error: builder for '/nix/store/jmqw7qynsmyw1vjkzwilm42bhalv85a4-python3.12-yowsup-3.3.0.drv' failed with exit code 2;
       last 25 log lines:
       > E   If you cannot immediately regenerate your protos, some other possible workarounds are:
       > E    1. Downgrade the protobuf package to 3.20.x or lower.
       > E    2. Set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python (but this will use pure-Python parsing and will be much slower).
       > E   
       > E   More information: https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
```
