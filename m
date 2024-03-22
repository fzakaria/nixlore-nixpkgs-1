From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ami is not available in eu-west-1 for nixos-20.09
Date: Fri, 22 Mar 2024 20:48:37 +0000
Message-ID: <297750.c2015886770@nixpkgs.nixlore.dev>
In-Reply-To: <297750@nixpkgs.nixlore.dev>
References: <297750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297750#issuecomment-2015886770
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's [policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) to not accept PRs to EOL release branches (currently 23.05 and earlier, as NixOS does not provide LTS releases). I suppose this could be seen as a special case, though.
