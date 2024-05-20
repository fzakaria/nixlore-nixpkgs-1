From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove EOL OpenJDK versions
Date: Mon, 20 May 2024 19:27:58 +0000
Message-ID: <313210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313210
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216


## Issue description

Should we remove End-of-Life (EOL) OpenJDK versions?

This proposal suggests removing OpenJDK versions that have reached their end-of-life status after a specific timeframe. For example, we could remove versions that have been EOL for more than six months.

This approach would simplify JDK maintenance within nixpkgs. Users who require an EOL version, such as Java 16, could still access it through the Temurin JDK.

For an overview of JDK release dates see:

- https://en.wikipedia.org/wiki/Java_version_history#Release_table
- https://www.java.com/releases/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313210
