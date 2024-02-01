From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: Add extraArgs option
Date: Thu, 01 Feb 2024 08:25:41 +0000
Message-ID: <274662.c1920757432@nixpkgs.nixlore.dev>
In-Reply-To: <274662@nixpkgs.nixlore.dev>
References: <274662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274662#issuecomment-1920757432
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #272529 and #281421 are merged and built, I rebased this PR and included the various suggestions. It works great on my system, e.g. with

```
services.pcscd = {
    enable = true;
    extraArgs = [
      "-d"
    ];
}
```

@SuperSandro2000 feel free to review / merge.
