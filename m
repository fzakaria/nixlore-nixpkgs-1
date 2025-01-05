From: "ram-on" <ram-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sushi is not able to display WebP images
Date: Sun, 05 Jan 2025 12:58:28 +0000
Message-ID: <371121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371121
X-GitHub-Login: ram-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Sushi is not able to display WebP images.

## Steps To Reproduce

Sushi service was enabled:

```
services.gnome.sushi.enable = true;
```

and, the following package was installed:

```
webp-pixbuf-loader
```


## Expected behavior

Display webp images.

## Screenshots

![image](https://github.com/user-attachments/assets/9ad958b8-54c1-4c41-a060-92b689a74309)

## Additional context

N/A

## Metadata

N/A

## Notify maintainers

@bobby285271 
@hedning 
@jtojnar 
@dasj19

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371121
