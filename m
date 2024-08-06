From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: 0-unstable-2024-04-15 -> 1.0.0-alpha.1
Date: Tue, 06 Aug 2024 14:03:18 +0000
Message-ID: <329686.r2221411616@nixpkgs.nixlore.dev>
In-Reply-To: <329686@nixpkgs.nixlore.dev>
References: <329686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329686#pullrequestreview-2221411616
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tag should be in "rev", and I still don't think "epoch" is part of the version.  We almost always trim everything until the first number in Nixpkgs versions.
