From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: 2.53.0 -> 2.53.1, dependency cleanup
Date: Mon, 30 Oct 2023 00:11:51 +0000
Message-ID: <263909.r1703089410@nixpkgs.nixlore.dev>
In-Reply-To: <263909@nixpkgs.nixlore.dev>
References: <263909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263909#pullrequestreview-1703089410
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Self-test of CLI, needs `azure-mgmt-cdn` to be overridden in order to pass.

EDIT: There is no need to update to 2.53.1, this will be done in another PR, to keep this one on one specific goal, as indicated by the title.
