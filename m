From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Tue, 25 Mar 2025 15:54:19 +0000
Message-ID: <343254.c2751742508@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2751742508
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
LD_LIBRARY_PATH=/run/opengl-driver/lib strace ./result/bin/mistralrs-server -i plain -m meta-llama/Meta-Llama-3.1-8B-Instruct -a llama
```

https://paste.glepage.com/raw/snake-lizard-dove
