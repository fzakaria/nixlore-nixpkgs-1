From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.44.1 -> 2.45.1
Date: Thu, 30 May 2024 04:25:29 +0000
Message-ID: <315696.r2087198003@nixpkgs.nixlore.dev>
In-Reply-To: <315696@nixpkgs.nixlore.dev>
References: <315696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315696#pullrequestreview-2087198003
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. This needs to go through staging
2. This release contains overly aggressive fsck changes that break external git tools such as git-lfs and git-annex. The revert is apparently already queued, so we may want to wait for that
