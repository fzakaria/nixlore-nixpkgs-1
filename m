From: "Ahwxorg" <Ahwxorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invidious fails to load
Date: Wed, 21 Aug 2024 16:49:34 +0000
Message-ID: <336358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336358
X-GitHub-Login: Ahwxorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Invidious does not load images or videos

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define `services.invidious.enable = true;` in your configuration
2. Navigate to a YouTube video on Invidious
3. It does not load

### Expected behavior
It works; videos load, no issues.

### Screenshots
![image](https://github.com/user-attachments/assets/650e5676-63ac-4c93-b80b-1bc2239d6fcf)

### Additional context
[Try it yourself](https://video.liv.town/feed/popular)

### Notify maintainers

@999eagle @GaetanLepage @sbruder @pbsds

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ > nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.11 (Vicuna), 24.11.20240818.8a33541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/d9gbq853jvbccrz5g3y0irbwgc57w137-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336358
