From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Fri, 13 Dec 2024 11:48:12 +0000
Message-ID: <362414.c2541271799@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2541271799
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on x86_64-darwin following looks like a build agent setup issue?
```
       > FATAL: mkdir('/var/tmp/_bazel__nixbld1'): (error: 13): Permission denied
```
