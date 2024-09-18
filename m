From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModemManager.service does not start automatically by enabling the service
Date: Wed, 18 Sep 2024 23:21:48 +0000
Message-ID: <270809.c2359615746@nixpkgs.nixlore.dev>
In-Reply-To: <270809@nixpkgs.nixlore.dev>
References: <270809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270809#issuecomment-2359615746
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I worked out it, my unlock script required some more paths:

```
path = [pkgs.libqmi pkgs.gawk pkgs.xxd];
```

Suspect mine doesn't require libqmi actually, but can't hurt.
