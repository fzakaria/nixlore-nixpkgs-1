From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.langgraph: relax `langgraph-sdk` dependency version
Date: Fri, 01 Nov 2024 18:55:13 +0000
Message-ID: <352850.c2452420968@nixpkgs.nixlore.dev>
In-Reply-To: <352850@nixpkgs.nixlore.dev>
References: <352850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352850#issuecomment-2452420968
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there was a bad commit along the way (not you) that assigned incorrect version numbers (and thus the runtime version check errors). I can have a PR for that shortly.
