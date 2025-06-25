From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Wed, 25 Jun 2025 20:42:09 +0000
Message-ID: <418303.r2959603168@nixpkgs.nixlore.dev>
In-Reply-To: <418303@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#pullrequestreview-2959603168
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick test and `cynthion flash analyzer` works 👍, but `cynthion flash facedancer` fails with:

```
The Cynthion 'moondancer.bin' asset could not be located.
```

Still, this is better than what was there before, so perhaps facedancer could be fixed in another PR. It should only take building the rust firmware anyway.

I don't have any strong opinions on the script that builds the gateware, to me it seems fine.
