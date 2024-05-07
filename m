From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: 3.75.0 -> 3.75.1
Date: Tue, 07 May 2024 09:07:04 +0000
Message-ID: <309775.c2097812468@nixpkgs.nixlore.dev>
In-Reply-To: <309775@nixpkgs.nixlore.dev>
References: <309775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309775#issuecomment-2097812468
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this update fix the problem I'm getting on `3.75.0`? :

```
$ trufflehog git https://github.com/...
2024-05-07T11:04:58+02:00       error   trufflehog      error occurred with trufflehog updater 🐷       {"error": "cannot move binary (exit status 1)"}
```
