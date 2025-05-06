From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Tue, 06 May 2025 19:11:19 +0000
Message-ID: <403805.c2855641750@nixpkgs.nixlore.dev>
In-Reply-To: <403805@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#issuecomment-2855641750
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM, but I think that zeroad needs to be fixed before merging this.

@marcin-serwin I rolled back to the fixed -beta4 to restore compatibility with zeroad. Not seeing any regressions in nixpkgs-review from this.
