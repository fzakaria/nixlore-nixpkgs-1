From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Sat, 05 Apr 2025 07:03:39 +0000
Message-ID: <394957.c2780364045@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#issuecomment-2780364045
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think it’s fine to have a separate commit containing all the formatting changes as long as you add it to `.git-blame-ignore-revs` and you could make the commit title a bit more specific like `nixVersions: format`
