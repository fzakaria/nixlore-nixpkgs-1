From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {buildNpmPackage,node-gyp}: fix cross builds
Date: Mon, 14 Apr 2025 11:37:37 +0000
Message-ID: <387729.c2801420616@nixpkgs.nixlore.dev>
In-Reply-To: <387729@nixpkgs.nixlore.dev>
References: <387729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387729#issuecomment-2801420616
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node-gyp is now broken for me on master:
```
node-gyp-11.2.0-npm-deps> Running phase: patchPhase
node-gyp-11.2.0-npm-deps> substituteStream() in derivation node-gyp-11.2.0-npm-deps: ERROR: pattern sys.platform doesn't match anything in file 'gyp/pylib/gyp/MSVSNew.py'
