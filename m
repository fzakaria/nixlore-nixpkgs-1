From: "consistency123" <consistency123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.4.6 -> 5.6.2
Date: Sat, 01 Jun 2024 03:58:04 +0000
Message-ID: <315740.r2092003157@nixpkgs.nixlore.dev>
In-Reply-To: <315740@nixpkgs.nixlore.dev>
References: <315740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315740#pullrequestreview-2092003157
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
  rev = "v${version}"; / rev = "3ec664d3f652133136587a51d4505b1abe1acdd7";
  hash = ""
};
```
