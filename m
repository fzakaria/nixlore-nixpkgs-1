From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: refactor k3s multi node test
Date: Thu, 14 Nov 2024 18:57:38 +0000
Message-ID: <355230.r2436965029@nixpkgs.nixlore.dev>
In-Reply-To: <355230@nixpkgs.nixlore.dev>
References: <355230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355230#pullrequestreview-2436965029
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@rorosen Sorry about the extra work. I have separated the package fix from the refactor at #355964

#355964 can be reviewed/merged right now.

The refactor here needs more investigation because something weird is going on. And I don't know why yet. My aarch64 building setup (where error shows) is awful, it's RPi4 and it's so slow. I'm out of time to finish testing this for the moment.
