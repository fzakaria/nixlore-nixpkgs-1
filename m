From: "felipelalli" <felipelalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Coldcard (Coinkite's hardware wallet) in the "electrum" package
Date: Sat, 28 Sep 2024 05:45:02 +0000
Message-ID: <343899.c2380419075@nixpkgs.nixlore.dev>
In-Reply-To: <343899@nixpkgs.nixlore.dev>
References: <343899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343899#issuecomment-2380419075
X-GitHub-Login: felipelalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Coldcard should be supported because the `ckcc-protocol` dependency is added.
> 
> Missing `safet` is a red herring, it has nothing to do with Coldcard integration. Like I said earlier, Safe-T is a now defunct fork of Trezor which breaks Trezor integration.
> 
> What error do you see in the console?

Unfortunately, adding `ckcc-protocol` does not solve the problem.

```
No hardware device detected.

On Linux, you might have to add a new permission to your udev rules.


Debug message
  safe_t: (error getting device infos)
    Missing libraries for safe_t.
        ModuleNotFoundError("No module named 'safetlib'")
    Make sure you install it with python3
```
