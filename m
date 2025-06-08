From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-base: fix build with disabled X11
Date: Sun, 08 Jun 2025 20:26:19 +0000
Message-ID: <414799.c2954262158@nixpkgs.nixlore.dev>
In-Reply-To: <414799@nixpkgs.nixlore.dev>
References: <414799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414799#issuecomment-2954262158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the error you received? For me this works on current master:

```
nix-build --expr 'with import ./. {}; gst_all_1.gst-plugins-base.override { enableX11 = false; }'
```
