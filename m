From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: improve doc and code about configFile and adaptive
Date: Wed, 15 May 2024 21:37:01 +0000
Message-ID: <309455.r2059062913@nixpkgs.nixlore.dev>
In-Reply-To: <309455@nixpkgs.nixlore.dev>
References: <309455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309455#pullrequestreview-2059062913
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the [format rfc][rfc] has been merged, all nix code in Nixpkgs will be formatted in the future.  Formatting in this PR is not necessary and will add noise to `git blame`.  Could you remove the formating part?

[rfc]: https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md
