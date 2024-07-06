From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle: 0.8 -> 0.9
Date: Sat, 06 Jul 2024 06:22:17 +0000
Message-ID: <324976.c2211678265@nixpkgs.nixlore.dev>
In-Reply-To: <324976@nixpkgs.nixlore.dev>
References: <324976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324976#issuecomment-2211678265
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar the `symlinkJoin` method in `passthru` doesn't work (`NAUTILUS_PYTHON_DEBUG=misc ./result/bin/nautilus` no related outputs), but putting them in `environment.systemPackages` should work. I don't quite understand why the former doesn't work when both work the same way? Could you help me debug it?
