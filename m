From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci: add Github `setup.yml` configuration file for `repository` and `branches`
Date: Thu, 06 Jun 2024 09:10:05 +0000
Message-ID: <317694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317694
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

This draft PR proposes the introduction of a new configuration file, `.github/setup.yml` and the use of the [Github Setup app](https://github.com/apps/settings) to manage the repository settings through code rather than through the GitHub UI.

- The file `.github/setup.yml` will contain all the repository settings that were previously managed through the GitHub UI
- Managing settings via this file will make it impossible to change these settings through the UI, promoting consistency and auditability, all changes to repository settings will be tracked in the version control system, providing a clear history of modifications
- The file will include configurations for branch policies and restrictions
- This will include settings for branch protection rules, such as required status checks, required reviews, and restrictions on who can push to specific branches. Currently, only the `master` branch has been setup, in a very non-restrictive setting
- Branch restriction rules can streamline the review process, helping maintainers focus on high-quality contributions and saving time on administrative tasks (For example, as long as all the review feedback are not addressed, this is not possible to merge a PR).

### Potential future considerations

- Continuous monitoring and updating of the `.github/setup.yml` file as repository needs evolve
- Improve and refine the branch restriction rules
- Add more settings like `milestones`, `collaborators`, `labels` and `teams`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317694
base-commit: e319c6190493fab78072d35bd224109ddbee0339
