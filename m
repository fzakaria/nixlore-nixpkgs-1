From: "jee-mj" <jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: lmstudio-cuda / lmstudio-rocm
Date: Sat, 07 Sep 2024 18:08:05 +0000
Message-ID: <340346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340346
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package `lmstudio` already exists as is.

**LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)**

* homepage URL: https://lmstudio.ai/
* source URL: https://github.com/NixOS/nixpkgs/blob/6f6c45b5134a8ee2e465164811e451dcb5ad86e3/pkgs/by-name/lm/lmstudio/package.nix
* license: unfree
* platforms:
    * [aarch64-darwin](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.lmstudio.aarch64-darwin)
    * [aarch64-linux](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.lmstudio.aarch64-linux)
    * [i686-linux](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.lmstudio.i686-linux)
    * [x86_64-linux](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.lmstudio.x86_64-linux)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

@cig0 @eeedean regarding `pkgs.lmstudio`

This package does not install correctly. LMStudio supports GPU rendering which does not work with this package.

Instead of submitting this as a bug report, I thought that it might be wiser to submit it as a package request because someone might want to use their threadripper without a gpu to run models for whatever reason.

I am not touching LMStudio anymore because in their discord a reputable super mod has mentioned that they will never open source the project, and I am going to GPT4ALL, but since you guys maintain the standard `lmstudio` package I'm raising this ticket for anyone who doesn't mind/prefers LMStudio.

Regards,

jee-mj

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340346
