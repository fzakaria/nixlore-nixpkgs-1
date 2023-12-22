From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-helper: fix build on aarch64
Date: Fri, 22 Dec 2023 11:53:34 +0000
Message-ID: <275907.r1794382396@nixpkgs.nixlore.dev>
In-Reply-To: <275907@nixpkgs.nixlore.dev>
References: <275907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275907#pullrequestreview-1794382396
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have an `aarch64-linux` device to run nixpkgs-review on. You may want to do it :smile: 

This is how I do it (assuming flakes are enabled):

```
nix run .#nixpkgs-review -- pr --post-result 275907
```

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
