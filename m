From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Fri, 29 Mar 2024 19:08:33 +0000
Message-ID: <300055.c2027638265@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2027638265
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully that means we're not directly impacted?
```
Observed requirements for the exploit:
(...)
b) argv[0] needs to be /usr/sbin/sshd
```
