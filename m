From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Wed, 12 Jun 2024 20:21:33 +0000
Message-ID: <319131.c2163832432@nixpkgs.nixlore.dev>
In-Reply-To: <319131@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#issuecomment-2163832432
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[hyprland_updater.patch.txt](https://github.com/user-attachments/files/15810542/hyprland_updater.patch.txt)
Might be a pretty crude approach, and it's definitely ugly, but it does the job well.

`hyprctl version` output:
```
› hyprctl version              
Hyprland, built from branch main at commit ea2501d4556f84d3de86a4ae2f4b22a474555b9f  (props: bump version to 0.41.0).
Date: 2024-06-10
Tag: v0.41.0, commits: ea2501d4556f84d3de86a4ae2f4b22a474555b9f

flags: (if any)
```

EDIT: forgot to plug it in the derivation's `passthru.updateScript`.
P.S.: while you're at it, try seeing if the script correctly updates to 0.41.1.
