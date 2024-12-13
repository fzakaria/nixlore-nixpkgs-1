From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Systemd 257
Date: Fri, 13 Dec 2024 23:16:21 +0000
Message-ID: <356818.c2542534084@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818#issuecomment-2542534084
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Four of the systemd tests fail and all the rest succeed:
> 
>     1. `nixosTests.systemd-boot.basic`
> 
>     2. `nixosTests.systemd-boot.basicXbootldr`
> 
>     3. `nixosTests.systemd-repart.after-initrd`
> 
>     4. `nixosTests.systemd-repart.basic`

It appears these fail on `master` as well
