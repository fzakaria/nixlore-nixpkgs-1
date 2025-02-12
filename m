From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: Ignore null packages
Date: Wed, 12 Feb 2025 10:06:14 +0000
Message-ID: <381262.r2611413924@nixpkgs.nixlore.dev>
In-Reply-To: <381262@nixpkgs.nixlore.dev>
References: <381262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381262#pullrequestreview-2611413924
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: does `trace` output the string in stderr or stdout?

If it shows it in stderr, checks will fail after https://github.com/NixOS/nixpkgs/pull/381266#event-16270914564
