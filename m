From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mealie failing to launch with `PermissionError: [Errno 13] Permission denied: '/run/secrets'` after updating to 1.9.0
Date: Mon, 16 Sep 2024 19:00:09 +0000
Message-ID: <321623.c2353690576@nixpkgs.nixlore.dev>
In-Reply-To: <321623@nixpkgs.nixlore.dev>
References: <321623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321623#issuecomment-2353690576
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still experiencing this issue when Mealie first starts after boot, but it goes away after restarting the service.

```
Secrets directory '/run/secrets' cannot be read from. Check permissions
```

I'm guessing it's because sops-nix hasn't setup the `/run/secrets` directory yet? Should I open a new issue?
