From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox: fetchurl uses toybox's tar implementation and fails
Date: Sat, 10 Feb 2024 15:55:52 +0000
Message-ID: <287787.c1937049739@nixpkgs.nixlore.dev>
In-Reply-To: <287787@nixpkgs.nixlore.dev>
References: <287787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287787#issuecomment-1937049739
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toybox` isn't really supposed to be used in stdenv, and the original issue is better addressed in other ways.
