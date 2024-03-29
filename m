From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.whey
Date: Fri, 29 Mar 2024 00:42:15 +0000
Message-ID: <299872.c2026397050@nixpkgs.nixlore.dev>
In-Reply-To: <299872@nixpkgs.nixlore.dev>
References: <299872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299872#issuecomment-2026397050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  whey depends on consolekit which depends on coincidence which is built using whey

Ideally we can make that upstream's problem. But their list of dependencies is pretty extensive.

Why do we need this?
