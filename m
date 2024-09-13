From: "rathmerdominik" <rathmerdominik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gotenberg Core dumped on service start
Date: Fri, 13 Sep 2024 15:26:08 +0000
Message-ID: <341605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341605
X-GitHub-Login: rathmerdominik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gotenberg crashes immediately on startup

### Steps To Reproduce
Enter the following into your nix config:

```
services.gotenberg = {
    enable = true;
}
```

### Expected behavior
It not crashing but starting up normally

### Screenshots
![image](https://github.com/user-attachments/assets/d2f8aee3-50c7-422b-9a35-ac777a172eb2)

### Additional context
Gotenberg was to be used in conjunction with paperless-ngx.
[Here](https://github.com/rathmerdominik/nixie/blob/main/servers/xenon/paperless-ngx.nix) is the entire file

### Notify maintainers
@pyrox0 @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[dominik@xenon:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qpg5mwsind2hy35b9vpk6mx4jimnypw0-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341605
