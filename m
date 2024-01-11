From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs: sudo must be owned by uid 0 and have the setuid bit set
Date: Thu, 11 Jan 2024 21:14:58 +0000
Message-ID: <280281.c1887973166@nixpkgs.nixlore.dev>
In-Reply-To: <280281@nixpkgs.nixlore.dev>
References: <280281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280281#issuecomment-1887973166
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you remember to add `security sudo enable = false;` to your config?

It didn't help
```
  security.sudo.enable = false;
  security.sudo-rs = {
    enable = true;
    execWheelOnly = false;
  };
```
