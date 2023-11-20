From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: fix submodule fetching
Date: Mon, 20 Nov 2023 10:57:25 +0000
Message-ID: <268557.r1739520633@nixpkgs.nixlore.dev>
In-Reply-To: <268557@nixpkgs.nixlore.dev>
References: <268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268557#pullrequestreview-1739520633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

while we are at it we should fix some of the vendoring. We should at least the anno dominion old libssh they are using https://github.com/canonical/multipass/blob/main/.gitmodules#L7C8-L8C1

Same with yaml-cpp. If the one patch they have applied is not upstream yet, we should fetch that instead.
