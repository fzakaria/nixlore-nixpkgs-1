From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Sun, 22 Dec 2024 06:42:35 +0000
Message-ID: <366956.c2558351233@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#issuecomment-2558351233
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it challenging to build thorium from source? It seems strange to point `thorium` to the MacOS binary on all systems.
> 
> Update: After reading the build instructions, I agree that packaging from source would be challenging. It's okay to package for the platforms available to you. People who want to use it on other platforms could submit subsequent PRs.

Yeah, I made my attempt at building from source but working with depot_tools was a much larger task than expected.
