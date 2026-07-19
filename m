From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 19 Jul 2026 21:42:46 +0000
Message-ID: <412777.c5017480883@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-5017480883
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have:

```
services.resolved.settings.Resolve.MulticastDNS = "off";
```

I imagine this ends up being interpreted as the same thing?
