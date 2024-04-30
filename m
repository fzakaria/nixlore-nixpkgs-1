From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Tue, 30 Apr 2024 06:13:23 +0000
Message-ID: <286267.c2084456453@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-2084456453
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to start a longer discussion about pruning old OpenJDK packages overall (Including AdoptOpenJDK and OpenJDK 12/13/14/15/16), however for the sake of not letting this PR rot any longer, those will be taken to another separate PR for discussion.

Considering nothing within Nixpkgs itself uses any of those, and they have all long been marked insecure, broken, or both, it is unlikely that it would be an issue. However it still warrants discussion.

For now, AdoptOpenJDK will remain as it is.
