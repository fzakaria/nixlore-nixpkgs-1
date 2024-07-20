From: "jan-kouba" <jan-kouba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: mdformat-gfm-alerts (python package)
Date: Sat, 20 Jul 2024 11:29:43 +0000
Message-ID: <328644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328644
X-GitHub-Login: jan-kouba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

An [mdformat](https://github.com/executablebooks/mdformat) plugin for [GitHub "Alerts"](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#alerts). "Alerts" are a block quote variation of admonitions that were proposed in this [community discussion](https://github.com/orgs/community/discussions/16925) and are currently a separate extension of the [GFM (GitHub-Flavored Markdown) syntax](https://github.github.com/gfm).

**Metadata**

* homepage URL: https://pypi.org/project/mdformat_gfm_alerts
* source URL: https://github.com/KyleKing/mdformat-gfm-alerts
* license: mit
* platforms: all (python)


This package will allow `mdformat` to properly process the admonition in md files as written on GitHub. Without the plugin `mdformat` will escape the square brackets in the admonitions.

```
> [!NOTE] 
> Some note
```
will become the following without the `mdformat-gfm-plugin`:
```
> \[!NOTE\] 
> Some note
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328644
