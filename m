From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klog-rs: init at 0.0.3
Date: Sat, 26 Oct 2024 14:27:19 +0000
Message-ID: <345863.r2397262733@nixpkgs.nixlore.dev>
In-Reply-To: <345863@nixpkgs.nixlore.dev>
References: <345863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345863#pullrequestreview-2397262733
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs :tada:

I havent' tested the kubernetes part, but everything compiles correctly. The diff looks good.

Could you fix up your commits? Optimally it should be two commits like this. Make sure to order the maintainer list change before the package commit.

```
maintainers: add tobifroe
klog-rs: init at 0.0.3
```
