From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kappanhang: clean up and provide update script
Date: Sat, 15 Feb 2025 21:32:55 +0000
Message-ID: <382022.r2619497839@nixpkgs.nixlore.dev>
In-Reply-To: <382022@nixpkgs.nixlore.dev>
References: <382022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382022#pullrequestreview-2619497839
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `pname` in `repo = pname` in `src` - that's an anti-pattern. Could you change that to `repo = "kappanhang"`?
