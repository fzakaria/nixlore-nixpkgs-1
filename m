From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systembridgeconnector: 4.1.5 -> 4.1.6
Date: Thu, 26 Jun 2025 12:16:59 +0000
Message-ID: <420113.r2961886505@nixpkgs.nixlore.dev>
In-Reply-To: <420113@nixpkgs.nixlore.dev>
References: <420113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420113#pullrequestreview-2961886505
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need `__darwinAllowLocalNetworking = true;` to pass tests on sandboxed darwin. Others fine
