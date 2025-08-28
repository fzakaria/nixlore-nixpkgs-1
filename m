From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Thu, 28 Aug 2025 22:17:40 +0000
Message-ID: <405920.r3166714477@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#pullrequestreview-3166714477
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm leaving a conceptual :x: on the concept of `fetchMazetteDeps`, which will download prebuilt binaries from GitHub and vendor them. I don't want to see that be a common pattern in Nixpkgs, or even a rare one.
