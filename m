From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Tue, 17 Jun 2025 07:55:02 +0000
Message-ID: <412668.c2979324350@nixpkgs.nixlore.dev>
In-Reply-To: <412668@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#issuecomment-2979324350
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed to add the following changes:
- Add assertions to make sure users set the required environment variables for startup
- Fixed the merge conflict in rl notes
- Used systemd.services environment where possible
- added @niklaskorz as maintainer
- changed logDir to dataDir
