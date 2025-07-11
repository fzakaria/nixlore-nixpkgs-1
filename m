From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Fri, 11 Jul 2025 18:18:32 +0000
Message-ID: <419494.rc2201483122@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.f478eeb42421@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.f478eeb42421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2201483122
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/result b/result
> @@ -0,0 +1 @@
> +/nix/store/dqxx91cb2kcynpyjyjf6443wflxg3kkg-vm-test-run-dsym

Please don't commit `./result`. You probably should set up a sane global `.gitignore` or respect the projects `.gitignore` which includes:
```gitignore
result
result-*
```
