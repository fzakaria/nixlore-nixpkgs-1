From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: fix build with FFmpeg 7
Date: Wed, 06 Nov 2024 22:09:22 +0000
Message-ID: <354089.c2460882068@nixpkgs.nixlore.dev>
In-Reply-To: <354089@nixpkgs.nixlore.dev>
References: <354089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354089#issuecomment-2460882068
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommended this fix in https://github.com/MCJack123/sanjuuni/issues/22:
```console
sed -i 's/swr_alloc_set_opts/swr_alloc_set_opts2/' configure
```
