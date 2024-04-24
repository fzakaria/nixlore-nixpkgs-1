From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add codemirror.dlang.org to the list of dub mirrors
Date: Wed, 24 Apr 2024 22:14:24 +0000
Message-ID: <301963.c2075942050@nixpkgs.nixlore.dev>
In-Reply-To: <301963@nixpkgs.nixlore.dev>
References: <301963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301963#issuecomment-2075942050
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry should we make lib.fakeHash disable fetching from mirrors? if we did that, it shouldn't be possible for misbehaving mirrors to inject malicious code.
