From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix iproute2 invocations including variables.
Date: Tue, 31 Oct 2023 04:02:33 +0000
Message-ID: <263976.c1786404747@nixpkgs.nixlore.dev>
In-Reply-To: <263976@nixpkgs.nixlore.dev>
References: <263976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263976#issuecomment-1786404747
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~is this related to `error: getting status of '/nix/store/fijy0dlyk5b06ay7nxg88lr7bp13hpjb-iproute2-6.5.0/etc': No such file or directory`? here's full stack trace https://gist.github.com/quinn-dougherty/bcd19ac1fbd3a17047f6410f829b3350 and here's the `flake.lock` https://github.com/quinn-dougherty/declare/blob/da8927c53b83d6bdbf7203f6d614e81ac35d6850/flake.lock#L819C5-L827C9 (`nix flake update` just a second ago tonight)~~ retracting comment cuz I found https://github.com/NixOS/nixpkgs/issues/263445, my bad
