From: "surprisetalk" <surprisetalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Fri, 19 Apr 2024 17:25:04 +0000
Message-ID: <297775.c2066992659@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2066992659
X-GitHub-Login: surprisetalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're running into the same issue.

Rolling back to Nixpkgs 23.11 seems to make everything behave nicely:

```yaml
inputs:
  nixpkgs:
    url: github:NixOS/nixpkgs/23.11
```
