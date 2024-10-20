From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sh: /dev/fd/63: No such file or directory
Date: Sun, 20 Oct 2024 18:00:16 +0000
Message-ID: <350071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350071
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~$ sudo sh <(curl -L https://nixos.org/nix/install) --daemon
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0[s  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  4267  100  4267    0     0   5879      0 --:--:-- --:--:-- --:--:--  5879

Sorry, try again.
[sudo] password for m*****: 
sh: /dev/fd/63: No such file or directory
```
OS: fedora 40 workstation (gnome).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350071
