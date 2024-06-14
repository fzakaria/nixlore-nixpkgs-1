From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_local-ai_2.15.0_=E2=86=92_2.16.0?=
Date: Fri, 14 Jun 2024 15:34:57 +0000
Message-ID: <319847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319847
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: local-ai
- Latest released version: 2.16.0

- Current version on the unstable channel:
- Current version on the stable/release channel:

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

On nixos-unstable, I currently have
`failed to initialize CUDA: CUDA driver is a stub library`
with
```
            local-ai-teto =  (prev.local-ai.override({
              with_cublas = true;
              with_tts = false;
              with_stablediffusion = false; # breaks with sthg about CUDA_RUNTIME_DIR
            }));
```
so I thought I would try an update even though it's probably going to change nothing.

**Notify maintainers**

@ck3d

I was wondering if you had a script to update  pkgs/by-name/lo/local-ai/package.nix ? I've started doing it manually but it's annoying. Might be worth adding one, would you accept one ?

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319847
