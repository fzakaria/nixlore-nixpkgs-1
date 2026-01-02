From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Fri, 02 Jan 2026 18:28:43 +0000
Message-ID: <354755.c3705988665@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3705988665
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okie, done!

Eventually I've decided to leave the `finalAttrs` pattern as [suggested previously](https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1928353718) - seems that most packages use it; other than that I've split the changes into separate commits.
