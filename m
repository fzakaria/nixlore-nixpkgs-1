From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: 1.24.0 -> 1.24.1
Date: Sun, 07 Apr 2024 14:38:44 +0000
Message-ID: <302174.c2041491531@nixpkgs.nixlore.dev>
In-Reply-To: <302174@nixpkgs.nixlore.dev>
References: <302174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302174#issuecomment-2041491531
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built for me. Still wild to me that this was done in a patch version of `lightningcss`.

Patch is made to the build instructions (Cargo.toml), no change has been made to the codebase. Upstream maintainer simply did not test the build on cargo auditable carefully.
