From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-dasbus-unstable
Date: Wed, 24 Jul 2024 05:25:55 +0000
Message-ID: <326465.c2246929003@nixpkgs.nixlore.dev>
In-Reply-To: <326465@nixpkgs.nixlore.dev>
References: <326465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326465#issuecomment-2246929003
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue:
https://github.com/dasbus-project/dasbus/issues/128
`pytest` 8.2 issue related to that:
https://github.com/pytest-dev/pytest/issues/12275

Currently builds on master, seems to have been fixed in https://github.com/NixOS/nixpkgs/pull/328185
