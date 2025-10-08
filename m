From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Wed, 08 Oct 2025 14:56:48 +0000
Message-ID: <266880.c3381968138@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#issuecomment-3381968138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re @MatthewCroughan 

I don't think this disqualifies docuseal from being merged into nixpkgs, company branding and advertisements don't seem reduce software security on the technical side. There are also no rules against packaging software with telemetry (for example, Firefox ootb is notorious for phoning home and bombarding the user with ads)

If there is a way to mitigate this on the nixos module side, that could be looked into (similar to setting firefox policy templates in nixos), but unless your aforementioned observations constitutes as a security threat and not a UX issue I don't think it's necessary.
