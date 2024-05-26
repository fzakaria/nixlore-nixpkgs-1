From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_plausible:_2.0.0_=E2=86=92_2.1.0?=
Date: Sun, 26 May 2024 06:15:34 +0000
Message-ID: <314768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314768
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: plausible
- Latest released version: 2.1.0

- Current version on the unstable channel: 2.0.0
- Current version on the stable/release channel: 2.0.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@xanderio

Note for maintainers: Please tag this issue in your PR.

Seems like there are couple breaking changes:

- community edition vs enterprise version (need to disable some features in the service module?)
- `TOTP_VAULT_KEY` is required to setup 2FA
- new SMTP client?

Release note: <https://github.com/plausible/analytics/releases/tag/v2.1.0>

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314768
