From: "StealthyKamereon" <StealthyKamereon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module improvement: gitlab-runner settings for individual runners
Date: Thu, 11 Jul 2024 07:48:37 +0000
Message-ID: <326256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326256
X-GitHub-Login: StealthyKamereon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Improvements**

The package `gitlab-runner` is missing alot of options for configuring individual runner.
While the `gitlab-runner` itself can have its settings set thanks to the `services.gitlab-runner.settings` option, a corresponding option is missing for the `services.gitlab-runner.services.<name>`.

**Proposed solution**

Implement an option named `services.gitlab-runner.services.<name>.additionalConfig` that will translate its fields to the [[runners]] section of the gitlab-runner `config.toml`.

You can find more information about the possible fields accepted in `config.toml` [here](https://docs.gitlab.com/runner/configuration/advanced-configuration.html).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326256
