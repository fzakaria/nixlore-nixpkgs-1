From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Sun, 08 Dec 2024 14:04:25 +0000
Message-ID: <363152.c2525990869@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2525990869
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to piggyback mentioning unrelated issues on another PR, but please do @ maintainers in issues.

---

This doesn’t seem to be a package request, but a feature request. I’ve relabeled, but I cannot change the title.

While it would likely be possible to create a wrapper that installs into `share/blender/<version>/extensions/system`, it’s not what I would really recommend. What I personally do is install Blender addons via Home Manager with simply e.g. `xdg.configFile."blender/${lib.versions.majorMinor blenderPkg.version}/scripts/addons".source = …`. It works great. Any request to have an enhanced version of that would be for Home Manager, though, not nixpkgs.
