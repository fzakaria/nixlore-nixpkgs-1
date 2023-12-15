From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/winbox: init
Date: Fri, 15 Dec 2023 23:50:59 +0000
Message-ID: <274519.r1785062345@nixpkgs.nixlore.dev>
In-Reply-To: <274519@nixpkgs.nixlore.dev>
References: <274519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274519#pullrequestreview-1785062345
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for cleaning this up & submitting. Works for me.

```
programs.winbox.enable = true;
programs.winbox.openFirewall = true;
```

Reviewed-by: ius <ius@users.noreply.github.com>
