From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/notesnook-server
Date: Tue, 21 Jan 2025 15:13:15 +0000
Message-ID: <375558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375558
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the proposed module

Notesnook is a e2ee notes app. Recently the sync server was made open source, allowing users to self-host the service.

There are instructions over at [streetwriters/notesnook-sync-server](https://github.com/streetwriters/notesnook-sync-server)

There is also a docker compose https://github.com/streetwriters/notesnook-sync-server/blob/master/docker-compose.yml

I am not nix-savvy enough to know how to implement the different containers as systemd modules and have them talk to each other -- so I am making this request in case anyone has the time/knowledge for it. thanks

### Additional context

_No response_

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375558
