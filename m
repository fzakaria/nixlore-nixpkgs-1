From: "jaseg" <jaseg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resvg: 0.41.0 -> 0.42.0
Date: Sat, 22 Jun 2024 08:17:52 +0000
Message-ID: <316461.c2183913314@nixpkgs.nixlore.dev>
In-Reply-To: <316461@nixpkgs.nixlore.dev>
References: <316461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316461#issuecomment-2183913314
X-GitHub-Login: jaseg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wulfsta (gerbolyze author here) If you can more easily install Python packages, as a workaround, you can use gerbolyze with a WASI'fied resvg build that I put on PyPI [here](https://pypi.org/project/resvg-wasi/). Performance is worse than native, but still okay.
