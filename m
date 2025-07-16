From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: microsoft/edit
Date: Wed, 16 Jul 2025 16:59:45 +0000
Message-ID: <409392.c3079468917@nixpkgs.nixlore.dev>
In-Reply-To: <409392@nixpkgs.nixlore.dev>
References: <409392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409392#issuecomment-3079468917
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It cannot get backported because 25.05 is on rustc 1.86.0, which is one version too old:
```
msedit> error: rustc 1.86.0 is not supported by the following packages:
msedit>   edit@1.2.0 requires rustc 1.87
```
