From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vmware unlocker NixOS for configuration.nix
Date: Sun, 01 Sep 2024 12:17:14 +0000
Message-ID: <338728.c2323315131@nixpkgs.nixlore.dev>
In-Reply-To: <338728@nixpkgs.nixlore.dev>
References: <338728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338728#issuecomment-2323315131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we don't need an extra option just to do this:

```
virtualisation.vmware.host.package = pkgs.vmware-workstation.override { enableMacOSGuests = true; };
```

This is probably turned off by default to not increase closure size.
