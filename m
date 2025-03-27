From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ioitiki/code-cursor 45- > 47
Date: Thu, 27 Mar 2025 04:58:01 +0000
Message-ID: <393606.r2719594646@nixpkgs.nixlore.dev>
In-Reply-To: <393606@nixpkgs.nixlore.dev>
References: <393606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393606#pullrequestreview-2719594646
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Please stop submitting these mixed-version PRs. If Cursor ships linux and Darwin at the same version, we can talk about what else would be needed.

2. You can't just delete lines in the installation script without stating your reasoning and showing how you tested it. It appears you have looked at an unpacked AppImage, but you need to look at it in more depth.

3. Please check the issues and existing PRs to see if you're duplicating anybody's work. There's both an update request and a tracking bug that show I've been working on this for quite some time.
