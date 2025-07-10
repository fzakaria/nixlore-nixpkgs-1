From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `legacyPackages` performance
Date: Thu, 10 Jul 2025 09:21:14 +0000
Message-ID: <423290.c3056514730@nixpkgs.nixlore.dev>
In-Reply-To: <423290@nixpkgs.nixlore.dev>
References: <423290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423290#issuecomment-3056514730
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cpuTime` increases by 0.5% in https://github.com/NixOS/nixpkgs/actions/runs/16125573939#summary-45501864095. This isn't too important, but it's a little weird considering we're reducing eval time.
