From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin: move pins of dotnet-runtime and dotnet-sdk to top-level
Date: Mon, 22 Jan 2024 23:55:19 +0000
Message-ID: <283034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283034
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jellyfin: move pins of dotnet-runtime and dotnet-sdk to top-level

(This makes possible to override parameters)

- Alphabetically order parameters. (I know this is debatable, but shouldn't be IMO. Does not get more objective than this.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283034
base-commit: 98d778f0151f93ea9bf58c17917cc41dc9f535ac
