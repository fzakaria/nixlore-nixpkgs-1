From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sat, 25 May 2024 14:41:42 +0000
Message-ID: <287236.c2131298805@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2131298805
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When enabling `ui.enable`, only the `netbird-<name>` is added to the system path. The ui wrapper `netbird-ui-<name>` will not be easily accessible, except for the old `netbird.enable` where you add an explicit "as-default" wrapper.

Works fine for me:
```
> which netbird-ui-priv netbird-ui-sc
/run/current-system/sw/bin/netbird-ui-priv
/run/current-system/sw/bin/netbird-ui-sc
```
