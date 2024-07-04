From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlay: init at 0.6.0
Date: Thu, 04 Jul 2024 22:00:19 +0000
Message-ID: <324684.c2209595499@nixpkgs.nixlore.dev>
In-Reply-To: <324684@nixpkgs.nixlore.dev>
References: <324684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324684#issuecomment-2209595499
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test, it's enough to do

```bash
curl https://raw.githubusercontent.com/snyk/parlay/main/testing/sbom.cyclonedx.json | ./result/bin/parlay ecosystems enrich -
```
