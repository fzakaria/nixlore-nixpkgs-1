From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pynvml 11.5.0
Date: Mon, 04 Mar 2024 04:41:56 +0000
Message-ID: <293168.c1975688161@nixpkgs.nixlore.dev>
In-Reply-To: <293168@nixpkgs.nixlore.dev>
References: <293168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293168#issuecomment-1975688161
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to find time to look into this at some point relatively soon, but note that machine learning using 3.12 is probably not generally feasible in Nixpkgs yet (e.g. not all `torch` dependencies build).
