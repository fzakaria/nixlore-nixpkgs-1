From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add test to make sure licenses match those specified in the metadata
Date: Thu, 14 Mar 2024 23:16:39 +0000
Message-ID: <296014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296014
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i can tell this doesn't exist already, although i could be missing something

there's two main things that could be checked against:
1. the contents of a LICENSE or COPYING file
2. inspect `src.meta.homepage` and use a webscraper to extract the license info displayed by the git forge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296014
