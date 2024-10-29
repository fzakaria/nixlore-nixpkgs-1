From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: move to by-name
Date: Tue, 29 Oct 2024 12:24:08 +0000
Message-ID: <290196.r2401702011@nixpkgs.nixlore.dev>
In-Reply-To: <290196@nixpkgs.nixlore.dev>
References: <290196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290196#pullrequestreview-2401702011
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ofborg fails:
```
Running phase: buildPhase
zig build flags: -Dcpu=baseline -Doptimize=ReleaseSafe
error: unable to create compilation: DarwinSdkNotFound
```
