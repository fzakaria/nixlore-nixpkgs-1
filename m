From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib should have pcre2 in `propagatedBuildInputs`
Date: Sat, 27 Jan 2024 01:24:02 +0000
Message-ID: <284151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284151
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

glib pkg-config module depends on libpcre2, I found many downstream packages don't include pcre2.

for example, `opencv`, `awesome`, etc. It shows up like this in build logs:

```
opencv> Package libpcre2-8 was not found in the pkg-config search path.
opencv> Perhaps you should add the directory containing `libpcre2-8.pc'
opencv> to the PKG_CONFIG_PATH environment variable
opencv> Package 'libpcre2-8', required by 'glib-2.0', not found
```

### Notify maintainers

@lovek323 @7c6f434c 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284151
