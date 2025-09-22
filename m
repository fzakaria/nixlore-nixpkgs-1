From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostnamectl hostname --static` should be allowed
Date: Mon, 22 Sep 2025 17:31:02 +0000
Message-ID: <285464.c3320362165@nixpkgs.nixlore.dev>
In-Reply-To: <285464@nixpkgs.nixlore.dev>
References: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464#issuecomment-3320362165
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting hostname to machine id will be possible with #427968 

```
        * The /etc/hostname file may now include question mark characters
          ("?"), which when read will be initialized by hexadecimal digits
          hashed from the machine ID. This is useful when managing a fleet of
          devices that each shall have a valid and distinct hostname, generated
          in a predictable fashion. Example: if /etc/hostname contains
          "foobar-????-????" each booted system will end up with a hostname
          such as "foobar-7aaf-846c" or similar.
```
