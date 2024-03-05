From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [backport] php - many PR backports
Date: Tue, 05 Mar 2024 20:27:06 +0000
Message-ID: <293574.c1979581594@nixpkgs.nixlore.dev>
In-Reply-To: <293574@nixpkgs.nixlore.dev>
References: <293574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293574#issuecomment-1979581594
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc70b31d4372ba19b1b9c15b5f7ffe5a68108b93, 734d70dcf5d0452972814316103e238481552635, e67b2228bf3ff22d7f7bfd359460878a56f63018 and 69adecb8798a29a8c1d59a95287109e75aae1df2 are probably not fine to backport. They are either major upgrades or breaking changes.
