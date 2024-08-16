From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minio configuration is only possible via a hack
Date: Fri, 16 Aug 2024 05:06:22 +0000
Message-ID: <335025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335025
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is no documented way to pass configuration settings to minio, for example MINIO_DOMAIN. There's a hack which allows passing it via `rootCredentialsFile` though. In my opinion this parameter should change its name into `settingsFile` and there should be a few words added that MINIO_ROOT_USER and MINIO_ROOT_PASSWORD can be set there among other values.

### Notify maintainers
@bachp

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335025
