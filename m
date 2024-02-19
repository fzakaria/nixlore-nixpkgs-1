From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Accelerate requires unfree cudatoolkit now which wasn't necessary before
Date: Mon, 19 Feb 2024 21:40:07 +0000
Message-ID: <290035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290035
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in https://github.com/NixOS/nixpkgs/pull/289196 added a cudatoolkit (which requires allowUnfree to be set) as a strict dependency to accelerate which is king of frustrating if you have AMD card. Before it worked with fully open sourced free stack. Can it be made optional?

cc @mweinelt @fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290035
