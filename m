From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable amd gpu support
Date: Sun, 24 Mar 2024 19:13:37 +0000
Message-ID: <298135.c2016911270@nixpkgs.nixlore.dev>
In-Reply-To: <298135@nixpkgs.nixlore.dev>
References: <298135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298135#issuecomment-2016911270
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to build and use this derivation on my 6850U APU and get the same issues as described in #297487. 

`2024/03/24 (15:13:57) | INFO: Failed to load librocm_smi64.so, AMD GPUs will not be detected: librocm_smi64.so.6: cannot open shared object file: No such file or directory`
