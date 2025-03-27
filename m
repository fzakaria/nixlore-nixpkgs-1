From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Thu, 27 Mar 2025 05:41:06 +0000
Message-ID: <387511.r2719801861@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#pullrequestreview-2719801861
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apart from the missing QOL features, this looks good!

The module itself is really simple and users can expand on it in their config if they really miss those features (personally I don't use a custom dunst config  so this works just as well as hm's implementation). I'm not a big fan of home-manager's solution of just pkill-ing dunst, so I kinda like we don't have such a solution in nixpkgs.

One last thing to do from my review: please add a release note entry, as this is a module addition.
