From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Mon, 06 May 2024 17:21:26 +0000
Message-ID: <309293.c2096539640@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2096539640
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, perhaps this is some electron regression introduced in 29 and not fixed yet in 30. Should we drop back to 28 and report this upstream, either to Tetrio or Electron?

(Maybe it's good to try and reproduce this with some other app to check if it's truly an electron problem, or an issue with some setting tetrio uses.. maybe go into the Tetrio code and try and remove some flags they set to see if anything changes?)
