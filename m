From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendDerivation': init to fix overriding issues caused by lib.extendDerivation
Date: Fri, 01 Dec 2023 09:37:12 +0000
Message-ID: <269785.c1835771357@nixpkgs.nixlore.dev>
In-Reply-To: <269785@nixpkgs.nixlore.dev>
References: <269785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269785#issuecomment-1835771357
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just split the application part into #271391 and #271213, and only focus on the definition and testing of `lib.extendDerivation'` in this PR. Hope this helps.
