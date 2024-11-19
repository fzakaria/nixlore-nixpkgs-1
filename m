From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.5.1 -> 0.5.2
Date: Tue, 19 Nov 2024 05:15:13 +0000
Message-ID: <356353.c2484726938@nixpkgs.nixlore.dev>
In-Reply-To: <356353@nixpkgs.nixlore.dev>
References: <356353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356353#issuecomment-2484726938
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



The last force push  brought in the commit that now also fetches submodules.

nixpkgs-review failed because it is automatically rebasing on master, which already had that change.

the force push: https://github.com/NixOS/nixpkgs/compare/df54d02219152c3bfd69f268686e04ad17158a2f..9e335902fb3efcfbd279680aabcfdaa2005da342#diff-77d6ed0c1e97de400495829ad6c81d6da127ff83ff09d6d14ec9f887f46d4c67
