From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Sun, 04 Feb 2024 19:01:20 +0000
Message-ID: <286267.c1925882440@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-1925882440
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JDK builds in Nixpkgs definitely need better infrastructure. Needing to set things in a number of different places to mark a version as EOL, and update so many different packages, is likely what has led to the state of the JDK in Nixpkgs.
