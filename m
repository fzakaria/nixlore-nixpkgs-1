From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit-kde-agent: update suggests incorrect package
Date: Thu, 06 Mar 2025 22:07:23 +0000
Message-ID: <387246.c2705049753@nixpkgs.nixlore.dev>
In-Reply-To: <387246@nixpkgs.nixlore.dev>
References: <387246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387246#issuecomment-2705049753
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be fixed by adding an alias to [pkgs/kde/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/default.nix)?

```nix
polkit-kde-agent = self.polkit-kde-agent-1;
```

But I'm not sure if this would be desirable or not.
