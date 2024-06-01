From: "consistency123" <consistency123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-24.05] xz: 5.4.6 -> 5.4.7
Date: Sat, 01 Jun 2024 03:59:36 +0000
Message-ID: <315842.r2092003525@nixpkgs.nixlore.dev>
In-Reply-To: <315842@nixpkgs.nixlore.dev>
References: <315842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315842#pullrequestreview-2092003525
X-GitHub-Login: consistency123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why are we still not using [fetchFromGitHub](https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchfromgithub)?

```
src = fetchFromGitHub {
  owner = "tukaani-project";
  repo = "xz";
  rev = "v${version}"; / rev = "061a1e4d2d0b1c3f5c9a637fd94bac035a826340";
  hash = ""
};
```
