From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: allow users to set a custom background
Date: Sat, 07 Jun 2025 14:20:43 +0000
Message-ID: <403219.c2952541842@nixpkgs.nixlore.dev>
In-Reply-To: <403219@nixpkgs.nixlore.dev>
References: <403219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403219#issuecomment-2952541842
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to turn NumLock on by default in Cosmic compositor?

```nix
{
  xdg.configFile."cosmic/com.system76.CosmicComp/v1/keyboard_config".text = ''
    (
      numlock_state: BootOn,
    )
  '';
}
```
