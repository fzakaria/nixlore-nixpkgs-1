From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: migrate to pytest-cov-stub
Date: Sun, 04 Aug 2024 10:59:13 +0000
Message-ID: <331138.c2267499813@nixpkgs.nixlore.dev>
In-Reply-To: <331138@nixpkgs.nixlore.dev>
References: <331138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331138#issuecomment-2267499813
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. There are a bunch of packages that explicitly use `pytest-cov` rather than patching it out; maybe we should switch those in this PR too?
