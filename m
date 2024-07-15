From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: remove
Date: Mon, 15 Jul 2024 10:54:35 +0000
Message-ID: <327300.c2228221718@nixpkgs.nixlore.dev>
In-Reply-To: <327300@nixpkgs.nixlore.dev>
References: <327300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327300#issuecomment-2228221718
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd note that this is NO WAY related to `Hyprland`. (for me and other reviewers)

```log
Building from the upstream repo works fine.
❯  nix build github:hyprspace/hyprspace#hyprspace --print-out-paths
/nix/store/7pp0pwbmjkqvkmf6l9m554ycsbpfgi0g-hyprspace-0.10.1
```

CC: @Gerg-L @max-privatevoid
