From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.plugins: extend update script for source builds
Date: Sat, 28 Dec 2024 11:53:24 +0000
Message-ID: <366290.c2564306024@nixpkgs.nixlore.dev>
In-Reply-To: <366290@nixpkgs.nixlore.dev>
References: <366290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366290#issuecomment-2564306024
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya Hi! Can you review this PR and give feedback on whether we should backport #360031 ? I'm not entirely sure if this would be OK with the backports policy, though it seems Jetbrains IDEs have always been backported in the past?
If we don't want to backport I need to add the IDE builds of the source-built IDEs currently in 24.11 to this PR as well so we can at least backport this PR and fix https://github.com/NixOS/nixpkgs/issues/366062
