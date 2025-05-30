From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Fri, 30 May 2025 17:33:52 +0000
Message-ID: <404903.c2922978580@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#issuecomment-2922978580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
### Home-manager (Package is in Nixpkgs)
You can add this to your home-manager configuration to install gysmo..

{ pkgs, ... }:
{
  programs.gysmo = {
    enable = true;
  };
}
```

An addendum, Upstream shouldn't also pre-emptively advertise nixpkgs/home-manager support when it's not there.
