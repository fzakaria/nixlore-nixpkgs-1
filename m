From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.etc` cannot accept a directory as `source` with `mode` not equal to `"symlink"`
Date: Tue, 22 Jul 2025 08:50:01 +0000
Message-ID: <200744.c3101713312@nixpkgs.nixlore.dev>
In-Reply-To: <200744@nixpkgs.nixlore.dev>
References: <200744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200744#issuecomment-3101713312
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `source` can be a glob, although undocumented. If you append `/*` to it the content of the directory is copied, but the mode and ownership are not applied.
