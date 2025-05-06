From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Tue, 06 May 2025 18:02:41 +0000
Message-ID: <402853.r2819190588@nixpkgs.nixlore.dev>
In-Reply-To: <402853@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#pullrequestreview-2819190588
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-402853]$ openhue setup
[OK] Found Hue Bridge with IP '192.168.1.155'
[..] Please push the button on your Hue Bridge
.........
[OK] Successfully paired openhue with your Hue Bridge!
[OK] Configuration saved in file /home/sigmanificient/.openhue/config.yaml
[nix-shell:~/.cache/nixpkgs-review/pr-402853]$ openhue get light
ID    Name   Type          Status   Brightness   Room   
----  ----   ----          ----     ----         ----   
...   Main   sultan_bulb   [  ]     100%         Bedroom
...   Desk   sultan_bulb   [  ]     100%         Bedroom
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
