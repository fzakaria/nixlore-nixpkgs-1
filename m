From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-python-libraries: ignore packages with postFetch in src
Date: Sat, 02 Dec 2023 23:51:13 +0000
Message-ID: <271783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently naively generate the wrong hash, ignoring the `postFetch` step.

E.g. for the wheel package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271783
