From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-workspaces: 4.7.0.4312 -> 2024.8.5191 FHS
Date: Wed, 09 Apr 2025 14:40:03 +0000
Message-ID: <396863.c2789973384@nixpkgs.nixlore.dev>
In-Reply-To: <396863@nixpkgs.nixlore.dev>
References: <396863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396863#issuecomment-2789973384
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this:

```
NIXPKGS_ALLOW_UNFREE=1 nix run github:RohanHart/nixpkgs/aws-workspace-2024.8.5191#aws-workspaces --impure
```

I see the window, but if I try to connect, it is complaining about not PCoIP not enabled on my workspace. Do you have any idea on how to enable it?
