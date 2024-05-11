From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dash: use new python naming scheme, clean up
Date: Sat, 11 May 2024 15:31:57 +0000
Message-ID: <308889.c2105933976@nixpkgs.nixlore.dev>
In-Reply-To: <308889@nixpkgs.nixlore.dev>
References: <308889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308889#issuecomment-2105933976
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the future it's good to keep in mind that ofborg won't build commits that only specify `python3Packages`, only explicit versions (i.e., `python311Packages`)
