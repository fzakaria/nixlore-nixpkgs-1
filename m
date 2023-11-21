From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: GDLauncher Carbon
Date: Tue, 21 Nov 2023 22:03:01 +0000
Message-ID: <269067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269067
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
> GDLauncher is a custom Minecraft launcher written from the ground up in rust and solidJS. Its main goal is to make it easy and enjoyable to manage different Minecraft versions, install modloaders, mods and modpacks from different platforms, bringing the playing and modding experience to the next level!

This launcher is the successor to the old FOSS GDLauncher, rewritten in Rust, using electron. See issue for tracking packaging of original launcher #151244.

Unlike the launcher this is a successor to, building from source may not be a viable option as the launcher loses many features when built from source (from the discord, it "wont connect to our server / no curseforge support and you have to get your own mc auth stuff"). It's worth looking into what exactly is lost when building from source and what alternatives there may be to those (e.g. our own implementations). It might also be beneficial to provide a binary package along side the source package.

**Metadata**

* homepage URL: https://gdlauncher.com/
* source URL:https://github.com/gorilla-devs/GDLauncher-Carbon
* license: unfree (BSL)
* platforms: linux, darwin

**Priorities**

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269067
