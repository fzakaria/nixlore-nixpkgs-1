From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_clickhouse_v24.3.2.23_=E2=86=92_v25.x?=
Date: Tue, 16 Jul 2024 17:08:41 +0000
Message-ID: <327700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327700
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: clickhouse
- Latest released version: [v24.6.2.17-stable](https://github.com/ClickHouse/ClickHouse/releases/tag/v24.6.2.17-stable)

- Current version on the unstable channel: 24.3.2.23
- Current version on the stable/release channel: 24.3.2.23

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

The `clickhouse` package currently in `nixpkgs` tracks an [old LTS version](https://github.com/ClickHouse/ClickHouse/releases/tag/v24.3.2.23-lts).

This package needs to be updated to default install the latest stable version, as this is recommended by upstream: https://clickhouse.com/docs/en/faq/operations/production - we also then need to provide users with a `clickhouse_lts` package.

**Notify maintainers**

@mbalatsko @orivej

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327700
