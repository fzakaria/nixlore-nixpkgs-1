From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler: fix hash
Date: Tue, 05 Dec 2023 23:20:44 +0000
Message-ID: <272373.r1766283470@nixpkgs.nixlore.dev>
In-Reply-To: <272373@nixpkgs.nixlore.dev>
References: <272373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272373#pullrequestreview-1766283470
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I believe it's due to fetchgit not being deterministic when using fetchSubmodules and deepClone see https://github.com/NixOS/nixpkgs/issues/100498 and https://github.com/NixOS/nixpkgs/issues/8567

https://github.com/NixOS/nixpkgs/pull/271667#issuecomment-1837407725

`deepClone = true;` needs to be removed otherwise the hashes will keep changing
