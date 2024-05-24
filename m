From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Fri, 24 May 2024 18:15:53 +0000
Message-ID: <309585.r2077575547@nixpkgs.nixlore.dev>
In-Reply-To: <309585@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#pullrequestreview-2077575547
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM and the NixOS part appears to be working but I'm not sure protontricks is as it's giving me:

```
protontricks (ERROR): Could not find configured Proton installation!
protontricks (ERROR): Active Proton installation could not be found automatically.
Proton installation could not be found!
```

Though I'm also getting the same error when I `steam-run` it which worked before?

Is it working on your end @diniamo?
