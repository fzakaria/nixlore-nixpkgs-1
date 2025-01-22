From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.astropy: Use 'ci' hypothesis-profile & reenable flaky tests
Date: Wed, 22 Jan 2025 15:24:48 +0000
Message-ID: <375791.r2567537291@nixpkgs.nixlore.dev>
In-Reply-To: <375791@nixpkgs.nixlore.dev>
References: <375791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375791#pullrequestreview-2567537291
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would also set `disabled = pythonOlder "3.11";` while we are here. (astropy uses datetime.UTC)

LGTM otherwise, thank you for investigating.
