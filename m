From: "actuday6418" <actuday6418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix version in package `ollama`
Date: Tue, 19 Dec 2023 14:39:50 +0000
Message-ID: <275422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275422
X-GitHub-Login: actuday6418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The ollama package displays version as `0.0.0` at runtime.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `ollama`
2. run `ollama -v`

### Expected behavior
It should display version `0.1.11`.

### Additional context
Based on the [script used to publish the package](https://github.com/jmorganca/ollama/blob/ed195f3562f2470ff7ac5cff8ce4ab93a98fefb8/scripts/publish.sh#L4), we need to set environment variable `VERSION` during the build.

### Notify maintainers

@dit7ya @elohmeier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275422
