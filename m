From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diesel-cli: adopt; modernize
Date: Tue, 09 Jul 2024 21:58:24 +0000
Message-ID: <319288.c2218801611@nixpkgs.nixlore.dev>
In-Reply-To: <319288@nixpkgs.nixlore.dev>
References: <319288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319288#issuecomment-2218801611
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes LGTM, but please squash down your changes to fewer commit since this strikes me excessive, maybe to about four? One for the reformat, one for by-name, and one for the adotion, and one for the rest. When adopting a package please make sure you add _who_ adopts the package in the title. The common schema is `somepackage: add maintainer foobar`
