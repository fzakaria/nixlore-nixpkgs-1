From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: init at 2.12.1
Date: Thu, 20 Feb 2025 20:46:13 +0000
Message-ID: <285832.r2631103283@nixpkgs.nixlore.dev>
In-Reply-To: <285832@nixpkgs.nixlore.dev>
References: <285832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285832#pullrequestreview-2631103283
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I had a previous version of this PR built locally just fine, which led me to believe this wasn't a true packaging issue. As I suspected, the sws version and reaper version just need to be in sync properly. 

Besides the bump, this should be formatted, and also refactored to use the finalAttrs pattern.
