From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-community: disable flaky test
Date: Sun, 25 May 2025 12:04:26 +0000
Message-ID: <408838.c2907785798@nixpkgs.nixlore.dev>
In-Reply-To: <408838@nixpkgs.nixlore.dev>
References: <408838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408838#issuecomment-2907785798
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On two of my machines, `test_llm_caching` seems to be failing too. Let's disable that test as well, I guess?
