From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hermitcli: init at 0.28.2
Date: Thu, 08 Feb 2024 22:18:35 +0000
Message-ID: <287322.r1871362202@nixpkgs.nixlore.dev>
In-Reply-To: <287322@nixpkgs.nixlore.dev>
References: <287322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287322#pullrequestreview-1871362202
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It'd be nice if we could inject the version in so it didn't say
```
[ryantm@replit1:~/p/nixpkgs]$ ./result/bin/hermit --version
devel (canary)
```
