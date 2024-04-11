From: "mikunimaru" <mikunimaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus module should not set `GTK_IM_MODULE = "ibus"` under gnome
Date: Thu, 11 Apr 2024 17:50:49 +0000
Message-ID: <300597.c2050204777@nixpkgs.nixlore.dev>
In-Reply-To: <300597@nixpkgs.nixlore.dev>
References: <300597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300597#issuecomment-2050204777
X-GitHub-Login: mikunimaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary workaround.
```
environment.variables.GTK_IM_MODULE = lib.mkForce "";
```

Perhaps the following patch is needed for ibus as well. Unfortunately I do not have time to work on it.
https://github.com/NixOS/nixpkgs/pull/278765/files
