From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build with dockerTools fails in GitHubRunnern
Date: Fri, 13 Jun 2025 14:39:03 +0000
Message-ID: <416467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416467
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iglu-sh/builder/actions/runs/15636860534/job/44054143826?pr=10

I try to build a docker with `dockerTools.buildImage` inside a github action. It works until I add `runAsRoot`. Any idea why this does not work? `x86_64-linux` works well. It only does not work with `aarch64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416467
