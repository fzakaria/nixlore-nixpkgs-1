From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.asteroid-filterbanks: fix build
Date: Thu, 28 Nov 2024 22:07:54 +0000
Message-ID: <359359.c2506803022@nixpkgs.nixlore.dev>
In-Reply-To: <359359@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359#issuecomment-2506803022
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime this will put it back the way the maintainer presumably intended it, and stop `identify` from inadvertently enabling tests on its dependencies.
