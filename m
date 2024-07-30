From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssm-session-manager-plugin is not being recognized
Date: Tue, 30 Jul 2024 16:37:49 +0000
Message-ID: <331117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331117
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Related PR: #318850
SSM plugin is not recognized by awscli. Resulting binary has a different name (`sessionmanagerplugin-main`) than what's intended (`session-manager-plugin`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to establish a connection through SSM

### Expected behavior
Sucessful connection to server

### Screenshots
```
SessionManagerPlugin is not found. Please refer to SessionManager Documentation here: http://docs.aws.amazon.com/console/systems-manager/session-manager-plugin-not-found
Connection closed by UNKNOWN port 65535
```
### Additional context

### Notify maintainers

@amarshall
@martinbaillie (appears as mbaille)
@katexochen (Who created https://github.com/NixOS/nixpkgs/commit/bbb49863d9b76d414a1da1d5ba5fa5b4aa4a64e8)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240728.038fb46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `/nix/store/56m6nvsymx61kw3pkdibnwwz7r4y4cmb-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331117
