From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regrippy: init at 2.0.1
Date: Sun, 22 Jun 2025 13:22:11 +0000
Message-ID: <412366.c2994212916@nixpkgs.nixlore.dev>
In-Reply-To: <412366@nixpkgs.nixlore.dev>
References: <412366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412366#issuecomment-2994212916
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Traceback (most recent call last):
>   File "/nix/store/n86bw6sja6p71fpy3f65k7vlphnl80zq-regippy-2.0.1/bin/.regrippy-wrapped", line 352, in <module>
>     main()
>     ~~~~^^
>   File "/nix/store/n86bw6sja6p71fpy3f65k7vlphnl80zq-regippy-2.0.1/bin/.regrippy-wrapped", line 318, in main
>     plugin = load_plugin(plugin_name)
>   File "/nix/store/n86bw6sja6p71fpy3f65k7vlphnl80zq-regippy-2.0.1/bin/.regrippy-wrapped", line 219, in load_plugin
>     raise ValueError(f"No such plugin: {plugin_name}")
> ValueError: No such plugin: regrippy
> ```
You need to add parameters. Check ```-h```
