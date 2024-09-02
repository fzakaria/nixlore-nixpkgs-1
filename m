From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] croc: 10.0.11 -> 10.0.13
Date: Mon, 02 Sep 2024 05:34:24 +0000
Message-ID: <338918.c2323850215@nixpkgs.nixlore.dev>
In-Reply-To: <338918@nixpkgs.nixlore.dev>
References: <338918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338918#issuecomment-2323850215
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried testing it; but, for some reason, receiving a test file doesn't work, I get this:

```

securing channel...2024/09/01 23:27:35 room (secure channel) not ready, maybe peer disconnected

```

*However*, it also happens with the previous version, so I'm inclined to think it's a local issue. 🤔


Update: just checked and it seems the tests are also failing for the automatic upgrade process(?)
