From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mvnd: init at 1.0.2
Date: Tue, 05 Nov 2024 14:21:08 +0000
Message-ID: <337151.r2415772348@nixpkgs.nixlore.dev>
In-Reply-To: <337151@nixpkgs.nixlore.dev>
References: <337151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337151#pullrequestreview-2415772348
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build for Mac is failing. ~~Please set meta.platforms = linux, or fix it.~~
Nevermind, this is related to graalvm: #354059
