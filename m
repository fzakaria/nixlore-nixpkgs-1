From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Tue, 30 Jan 2024 16:35:15 +0000
Message-ID: <280821.c1917440211@nixpkgs.nixlore.dev>
In-Reply-To: <280821@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#issuecomment-1917440211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the pytest check `test_change_custom_domain` fails on darwin, and the CI check for by-name will likely trigger on a force push.

Upstream doesn't mention darwin/macos in their docs and I don't want to spend my time maintaining that, mostly because I don't think anyone will host this on darwin, hence I am just setting platforms to linux.
