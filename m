From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails for multiple packages
Date: Mon, 27 Nov 2023 13:01:58 +0000
Message-ID: <270374.c1827792586@nixpkgs.nixlore.dev>
In-Reply-To: <270374@nixpkgs.nixlore.dev>
References: <270374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270374#issuecomment-1827792586
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe one addition. I am also able to build my system again If I rollback the generation of nixpkgs to an older version. Here is the output of

> sudo nix-channel --list-generations (in my generation that was last working)

```
  31   2023-11-05 20:45:04   
  32   2023-11-14 14:27:02   
  33   2023-11-21 20:57:05   (current)
  34   2023-11-26 16:42:25   
  35   2023-11-27 08:49:55   
```

Generation 34 is already showing the issues. So my guess is that a commit between the 21st and 26th saw that changes that cause my problems.
