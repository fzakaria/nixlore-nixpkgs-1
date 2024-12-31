From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka-unwrapped: 1.12.195 -> 1.12.196
Date: Tue, 31 Dec 2024 21:40:17 +0000
Message-ID: <368961.c2566722278@nixpkgs.nixlore.dev>
In-Reply-To: <368961@nixpkgs.nixlore.dev>
References: <368961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368961#issuecomment-2566722278
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ /nix/store/h5ya59nd461b3ccigb1gnv7yr35bfvl7-babashka-unwrapped-1.12.196/bin/bb
user=> (require '[clojure.string :as str]) 
nil
user=> (str/join " " ["happy" "new" "year!"])
"happy new year!"
```
