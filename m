From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Fri, 01 Dec 2023 14:23:46 +0000
Message-ID: <266283.c1836201969@nixpkgs.nixlore.dev>
In-Reply-To: <266283@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#issuecomment-1836201969
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message for adding the module should probably be 
```
nixos/(module): init module 

(Motivation for change. Link to release notes. Additional information.)
``` 
and only the package should include the version. I think the tests should go in the same commit as the module as well, and since 23.11 is out now, release notes should probably go in the next release?
