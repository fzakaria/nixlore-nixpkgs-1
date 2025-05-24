From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pixelorama: doesn't launch
Date: Sat, 24 May 2025 12:19:28 +0000
Message-ID: <408564.c2906804340@nixpkgs.nixlore.dev>
In-Reply-To: <408564@nixpkgs.nixlore.dev>
References: <408564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408564#issuecomment-2906804340
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the errors are pretty sus, it is trying to use method from godot that were introduced in 4.4, but we are building it with 4.3.
