From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Wed, 27 Mar 2024 12:25:41 +0000
Message-ID: <299476.c2022641721@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-2022641721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be

```nix
services.dbus.implementation = "broker";
```
