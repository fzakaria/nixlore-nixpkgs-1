From: "Talleyrand-34" <Talleyrand-34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild error when using Fish due to env variables
Date: Thu, 21 Mar 2024 08:29:31 +0000
Message-ID: <297651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297651
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When i do nixos-rebuild build-vm -I nixos-config=./configuration ignores -I and teakes /etc/nixos/configuration.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open fish shell
2. Go no nixos config
3. (Optional) delete /etc/nixos/configuration.nix
4. nixos-rebuild build-vm -I nixos-config=./configuration
5. Error (takes /etc/nixos/configuration is taken or err /etc/nixos/configuration.nix)

### Expected behavior
A clear and concise description of what you expected to happen.
result is in /nix/store....

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
As it says on https://wiki.nixos.org/wiki/Fish

'''
Warning! [As noted in the fish documentation](https://fishshell.com/docs/current/index.html#default-shell), using fish as your *login* shell (referenced in /etc/passwd) may cause issues because fish is not POSIX compliant. In particular, this author found systemd's emergency mode to be completely broken when fish was set as the login shell.
'''

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
--

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297651
