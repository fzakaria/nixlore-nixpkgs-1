From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turbo: 1.11.3 -> 1.13.2
Date: Wed, 01 May 2024 14:38:47 +0000
Message-ID: <301781.r2033741633@nixpkgs.nixlore.dev>
In-Reply-To: <301781@nixpkgs.nixlore.dev>
References: <301781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301781#pullrequestreview-2033741633
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The by-name check i'd say hit a snag in this case and can be ignored, as this package is not trivially migrated to by-name. 
CC @infinisil:  https://github.com/NixOS/nixpkgs/actions/runs/8908188109/job/24463383639?pr=301781 caused by https://github.com/NixOS/nixpkgs/pull/301781/commits/2c0219bb232c267fda35765954d0ca5df5fa3b08

This wrapping scheme fails to propagate `version` and `meta`, please try the following
