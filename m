From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog: 7.45.1 -> 7.48.1
Date: Wed, 25 Oct 2023 14:39:53 +0000
Message-ID: <263160.c1779433195@nixpkgs.nixlore.dev>
In-Reply-To: <263160@nixpkgs.nixlore.dev>
References: <263160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263160#issuecomment-1779433195
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My only worry is that a change to point buildGo122Module that results in a runtime failure may miss the regression even with the test. 

If there is no strict version control policy upstream, it's better for us to use the pinned version approach only when necessary.
