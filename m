From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: License is incorrect (now unfree)
Date: Sun, 22 Jun 2025 16:41:10 +0000
Message-ID: <419041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419041
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/open-webui/open-webui/commit/a76068d69cd59568b920dfab85dc573dbbb8f131 changed the license to BSD 3-Clause. Subsequently, the following commits made it unfree with additional restrictions:
- [chore: license "branding" clause](https://github.com/open-webui/open-webui/commit/60d84a3aae9802339705826e9095e272e3c83623)
- ["refac"](https://github.com/open-webui/open-webui/commit/a5476ef7d83de471405a46e745a123fb9d94f5e6)
- ["refac"](https://github.com/open-webui/open-webui/commit/8b9527d8870d5d8e71e6547562e093c12463db00)
- ["refac: wording"](https://github.com/open-webui/open-webui/commit/f0447b24ab5c8e3de7d84221823f948ec5c2b013)

nixpkgs currently ships 0.6.15, the license of which is the same as the trunk today (2025-06-22):

- Full text: https://github.com/open-webui/open-webui/blob/b5f4c85bb196c16a775802907aedd87366f58b0f/LICENSE
- History: https://github.com/open-webui/open-webui/commits/b5f4c85bb196c16a775802907aedd87366f58b0f/LICENSE

Upstream announcement: https://docs.openwebui.com/license

### Steps to reproduce

N/A

### Expected behaviour

The package is marked as unfree.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@drupol @shivaraj-bh 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419041
