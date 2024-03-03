From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herbstluftwm: fix unable to be started
Date: Sun, 03 Mar 2024 12:20:00 +0000
Message-ID: <271198.c1975142229@nixpkgs.nixlore.dev>
In-Reply-To: <271198@nixpkgs.nixlore.dev>
References: <271198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271198#issuecomment-1975142229
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this PR fixes both use-cases. Thank you!

```
desktopManager.xfce.enable = true;
windowManager.herbstluftwm.enable = true;
```

And then try to login with those sessions:

- none+herbstluftwm
- xfce+herbstluftwm

both work as expected.


It fixes the bug introduced in: https://github.com/NixOS/nixpkgs/pull/237364
