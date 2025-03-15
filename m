From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.2 -> 2025.8
Date: Sat, 15 Mar 2025 13:44:11 +0000
Message-ID: <390126.r2687751810@nixpkgs.nixlore.dev>
In-Reply-To: <390126@nixpkgs.nixlore.dev>
References: <390126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390126#pullrequestreview-2687751810
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functionality-wise working great, but crashes on exit:
```
fish: Job 1, '/nix/store/k6lc84hh1gy6bccx4la4…' terminated by signal SIGABRT (Abort)
```
