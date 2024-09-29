From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: fix build on `x86_64-darwin`
Date: Sun, 29 Sep 2024 04:45:01 +0000
Message-ID: <344906.c2381105840@nixpkgs.nixlore.dev>
In-Reply-To: <344906@nixpkgs.nixlore.dev>
References: <344906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344906#issuecomment-2381105840
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does somebody know what the ofborg errors for darwin mean?
> 
> The NixOS tests cannot be executed on darwin since that is another architecture.

Should gate the tests behind a linux check, if that's the case.
