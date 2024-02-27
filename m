From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: init at 0.7.0 take 2
Date: Tue, 27 Feb 2024 09:42:56 +0000
Message-ID: <291744.c1966155884@nixpkgs.nixlore.dev>
In-Reply-To: <291744@nixpkgs.nixlore.dev>
References: <291744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291744#issuecomment-1966155884
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nixpkgs-review pr 291744`

I was able to download models and run tabby with the cpu backend

```
tabby download --model "TabbyML/StarCoder-1B"
tabby serve --device cpu --model "TabbyML/StarCoder-1B"
```
