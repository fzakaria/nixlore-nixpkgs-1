From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: 0.8.9 -> 0.8.10
Date: Mon, 25 Mar 2024 11:25:33 +0000
Message-ID: <298890.c2017788198@nixpkgs.nixlore.dev>
In-Reply-To: <298890@nixpkgs.nixlore.dev>
References: <298890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298890#issuecomment-2017788198
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why we have plenty of 

```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/wkxhkd04kmacylhvp81hwh2fdysmr5sp-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}
```

for the tests on Darwin...
