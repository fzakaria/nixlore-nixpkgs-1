From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot sign in to Slack
Date: Fri, 05 Apr 2024 17:37:29 +0000
Message-ID: <301893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301893
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to sign in to slack, I am prompted by my browser to open Slack, but nothing happens and I am not signed in.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Open Slack
2. Click "Sign In to Slack"
3. Sign in on the browser window that opens
4. Click "Open Slack"

### Expected behavior

I am signed in to Slack.

### Screenshots

If applicable, add screenshots to help explain your problem.

![image](https://github.com/NixOS/nixpkgs/assets/45835846/404f69e7-af5c-444a-9c8a-682620d8ebf5)

![image](https://github.com/NixOS/nixpkgs/assets/45835846/985cba29-88c8-4b0a-b033-20705907aed5)

Nothing happens:

![image](https://github.com/NixOS/nixpkgs/assets/45835846/7fb90c14-6a70-4a97-952a-d8daf2750d25)

### Additional context

`slack` installed using `nix profile install nixpkgs#slack`

### Notify maintainers

@mmahut @amaxine

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[gavin@gavin-laptop-nixos-1:~]$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.2, nixpkgs: /nix/store/wx38bcq0bi8xhia8yq21syxlkf65fk4j-source
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301893
