From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sanic: 24.12.0 -> 25.3.0
Date: Fri, 23 May 2025 13:04:34 +0000
Message-ID: <409599.c2904358489@nixpkgs.nixlore.dev>
In-Reply-To: <409599@nixpkgs.nixlore.dev>
References: <409599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409599#issuecomment-2904358489
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Yes, after rebasing on top of https://github.com/NixOS/nixpkgs/pull/409605 I can confirm that `python313Packages.sanic` (and `python312Packages.sanic`) start working again for `--help` and basic server usecases. I haven't rebased the PR here so as to avoid running the CI again tho :)
