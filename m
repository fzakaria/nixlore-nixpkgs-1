From: "szucsitg" <szucsitg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: fix libxml2.12 breaking change
Date: Mon, 05 Feb 2024 12:32:35 +0000
Message-ID: <285822.c1926894079@nixpkgs.nixlore.dev>
In-Reply-To: <285822@nixpkgs.nixlore.dev>
References: <285822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285822#issuecomment-1926894079
X-GitHub-Login: szucsitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's broken on macOS, log is here: https://gist.github.com/szucsitg/79906f72e6e07cb48079b82cc0e12e63

vendored libxml2 was updated to 2.12, I'm pretty sure one of the reason was this: https://github.com/sparklemotion/nokogiri/releases/tag/v1.16.0
