From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvswitch: 3.4.0 breaks mandb build in NixOS
Date: Wed, 25 Sep 2024 02:42:37 +0000
Message-ID: <343687.c2372775599@nixpkgs.nixlore.dev>
In-Reply-To: <343687@nixpkgs.nixlore.dev>
References: <343687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343687#issuecomment-2372775599
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man pages are roughly the same between the two releases, but I don't know man syntax so some of the content could be breaking it?

```
nix-store --realize /nix/store/sab1avd8axlp5pq7sqx9g6cmscq6xz1w-openvswitch-3.3.0-man /nix/store/c00jdp024lanh92l7rigl3220rykl7s7-openvswitch-3.4.0-man
diff -r /nix/store/sab1avd8axlp5pq7sqx9g6cmscq6xz1w-openvswitch-3.3.0-man /nix/store/c00jdp024lanh92l7rigl3220rykl7s7-openvswitch-3.4.0-man
```
