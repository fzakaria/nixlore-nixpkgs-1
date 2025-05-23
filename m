From: "rencire" <rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Fri, 23 May 2025 00:45:52 +0000
Message-ID: <395096.c2902960700@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2902960700
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linuxmobile 

I had the same issue as OP, and was able to get build working for api level 34 following some of the steps above to set the gradle version to 8.8 and AGP version to 8.6.0.

Also fyi, because of this issue, I decided to create a tool to help specify presets of versions in my nix config.  If interested in, check out: https://github.com/rencire/devix/tree/main/templates/flutter
