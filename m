From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Tue, 22 Apr 2025 09:14:56 +0000
Message-ID: <371943.c2820689367@nixpkgs.nixlore.dev>
In-Reply-To: <371943@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#issuecomment-2820689367
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, as `__darwinAllowLocalNetworking` is already enabled, I'm scared we can't do much more here.

I guess we could distribute the pre-built jar for darwin and only build on linux?
