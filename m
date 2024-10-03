From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update failure: update-nongnu-devel
Date: Thu, 03 Oct 2024 00:01:56 +0000
Message-ID: <346034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346034
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to run the updaters, I bumped on a 404 error.

### Steps To Reproduce
```console
$> ./update-nongnu-devel
```
### Build log
```
in process nix-prefetch-url 'https://elpa.nongnu.org/nongnu-devel/devil-0.7.0.-2.3.0.20240129.2809.tar': died with exit code 1:
error: unable to download 'https://elpa.nongnu.org/nongnu-devel/devil-0.7.0.-2.3.0.20240129.2809.tar': HTTP error 404

       response body:

       <!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
       <html><head>
       <title>404 Not Found</title>
       </head><body>
       <h1>Not Found</h1>
       <p>The requested URL was not found on this server.</p>
       <hr>
       <address>Apache/2.4.61 (Debian) Server at elpa.nongnu.org Port 443</address>
       </body></html>
in process nix-prefetch-url 'https://elpa.nongnu.org/nongnu-devel/markdown-mode-2.7.-3.0.20240829.32430.tar': died with exit code 1:
error: unable to download 'https://elpa.nongnu.org/nongnu-devel/markdown-mode-2.7.-3.0.20240829.32430.tar': HTTP error 404

       response body:

       <!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
       <html><head>
       <title>404 Not Found</title>
       </head><body>
       <h1>Not Found</h1>
       <p>The requested URL was not found on this server.</p>
       <hr>
       <address>Apache/2.4.61 (Debian) Server at elpa.nongnu.org Port 443</address>
       </body></html>
in process nix-prefetch-url 'https://elpa.nongnu.org/nongnu-devel/paredit-27.-2.0.20230718.202710.tar': died with exit code 1:
error: unable to download 'https://elpa.nongnu.org/nongnu-devel/paredit-27.-2.0.20230718.202710.tar': HTTP error 404

       response body:

       <!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
       <html><head>
       <title>404 Not Found</title>
       </head><body>
       <h1>Not Found</h1>
       <p>The requested URL was not found on this server.</p>
       <hr>
       <address>Apache/2.4.61 (Debian) Server at elpa.nongnu.org Port 443</address>
       </body></html>
in process nix-prefetch-url 'https://elpa.nongnu.org/nongnu-devel/request-0.3.3.0.20230126.231738.tar': died with exit code 1:
error: Failed to open archive (truncated gzip input)

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@jian-lin @adisbladis

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20240930.b5b22b4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/y12nnpkkps5qlq3hn2jrm494j7227ik9-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346034
