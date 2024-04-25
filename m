From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Thu, 25 Apr 2024 23:12:32 +0000
Message-ID: <306616.r2023728889@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#pullrequestreview-2023728889
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The updater script works for me. A quick nix-diff of the PR shows the only change being the update from "22+36" to "22-ga" which is correct. Running the updater today causes an update from "22-ga" to "22.0.1-ga" which appears correct.

If the latest release always ends in `-ga`, perhaps it's better to strip that from the version? eg. `openjdk-22.0.1` instead of `openjdk-22.0.1-ga`.
