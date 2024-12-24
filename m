From: "kha20240826" <kha20240826@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Tue, 24 Dec 2024 10:42:29 +0000
Message-ID: <367876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367876
X-GitHub-Login: kha20240826
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

I'm not a nix expert just an user that use it in github action CI/CD using https://github.com/workflow/nix-shell-action

When trying to run this action with `awscli2` since today/yesterday I got a build failure

https://github.com/kha20240826/nix-gaction-awscli/actions/runs/12480564894/job/34831595489

Apparently it is due to some `flit-core` package upgrade not matching the `awscli` requirement

`flit_core (required: ('>=3.7.1', '<3.9.1')) (version installed: 3.10.0)`

## Build log

All logs are available here
https://github.com/kha20240826/nix-gaction-awscli/actions/runs/12480564894/job/34831595489

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367876
