From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Disable shadowstack
Date: Wed, 25 Sep 2024 19:23:35 +0000
Message-ID: <344292.c2375048822@nixpkgs.nixlore.dev>
In-Reply-To: <344292@nixpkgs.nixlore.dev>
References: <344292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344292#issuecomment-2375048822
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~pkgsExtraHardening.systemd is still failing for me with a different hardening issue.~~~

I ran against the wrong nixpkgs clone, ignore this.

```
> error: option 'cf-protection=return' cannot be specified on this target
       > 1 error generated.
```

@ofborg build pkgsExtraHardening.systemd
