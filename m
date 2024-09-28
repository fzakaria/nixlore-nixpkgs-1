From: "felipelalli" <felipelalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 4.5.3 -> 4.5.4
Date: Sat, 28 Sep 2024 08:53:19 +0000
Message-ID: <296487.c2380571884@nixpkgs.nixlore.dev>
In-Reply-To: <296487@nixpkgs.nixlore.dev>
References: <296487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296487#issuecomment-2380571884
X-GitHub-Login: felipelalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as SafeT is a dependency for Electrum to work with hard wallets, I think it makes sense to add it. When it's no longer a dependency, then we can remove it.

```
No hardware device detected.

On Linux, you might have to add a new permission to your udev rules.


Debug message
  safe_t: (error getting device infos)
    Missing libraries for safe_t.
        ModuleNotFoundError("No module named 'safetlib'")
    Make sure you install it with python3
 ```
