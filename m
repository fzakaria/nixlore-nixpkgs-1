From: "gerrydoro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cockpit: sscg command not found
Date: Sat, 24 May 2025 23:43:44 +0000
Message-ID: <410653.c2907446108@nixpkgs.nixlore.dev>
In-Reply-To: <410653@nixpkgs.nixlore.dev>
References: <410653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410653#issuecomment-2907446108
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick discovery I just made: for some reason, after adding the following directive in my `configuration.nix`, it just started working again

```nix
services.cockpit.settings.WebService.Origins = lib.mkForce "https://cockpit.mycool.domain wss://cockpit.mycool.domain";
```

I really don't see the correlation between this instruction and the `sscg: command not found` error so, it might be worth keep this issue opened and continue investigating.

If you instead think this should be closed. please do so.
Thank you
