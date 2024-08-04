From: "datner" <datner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Sun, 04 Aug 2024 14:46:36 +0000
Message-ID: <326406.c2267568767@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2267568767
X-GitHub-Login: datner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry if its unrelated, I am quite confident it is but I am also not savvy enough with nix to know with certainty.
I am developing an application that needs some very new apple-sdk features, specifically webview proxy api from the `NetworkExtension` framework (I guess technically the `Network` framework, extended), thats my context.
I am willing to introduce impurity or whatever else is necessary to just link my system framework to my nix env. Is the refactor related solving cases like mine so that no workaround would be required? Is there something I can do until it lands?
Again, sorry if I'm totally off here
