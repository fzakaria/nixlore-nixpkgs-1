From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarif-converter: init at 0.9.4
Date: Fri, 25 Apr 2025 18:16:18 +0000
Message-ID: <400882.c2831105946@nixpkgs.nixlore.dev>
In-Reply-To: <400882@nixpkgs.nixlore.dev>
References: <400882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400882#issuecomment-2831105946
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt why the testers.testVersion instead of versionCheckHook? Afaik the pass thru isn't ran by hydra whereas versionCheckHook is
