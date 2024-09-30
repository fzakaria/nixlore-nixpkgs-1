From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hatsu: init module
Date: Mon, 30 Sep 2024 15:02:42 +0000
Message-ID: <345102.c2383462831@nixpkgs.nixlore.dev>
In-Reply-To: <345102@nixpkgs.nixlore.dev>
References: <345102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345102#issuecomment-2383462831
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have retested on my machine and the updated module works fine.

```nix
{
  services.hatsu = {
    enable = true;
    settings = {
      HATSU_LISTEN_PORT = 4040;
      HATSU_DOMAIN = "hatsu.local";
      HATSU_PRIMARY_ACCOUNT = "kwaa.dev";
    };
  };
}
```
