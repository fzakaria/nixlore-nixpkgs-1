From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: puddletag: starting fails with TypeError
Date: Fri, 05 Apr 2024 15:01:17 +0000
Message-ID: <301857.c2040031798@nixpkgs.nixlore.dev>
In-Reply-To: <301857@nixpkgs.nixlore.dev>
References: <301857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301857#issuecomment-2040031798
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can reproduce, and I am pretty sure this is related to and fixed by https://github.com/NixOS/nixpkgs/pull/300887 which fixes an issue with `pyparsing`.
