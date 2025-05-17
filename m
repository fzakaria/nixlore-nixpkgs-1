From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jo: cleaning
Date: Sat, 17 May 2025 18:52:41 +0000
Message-ID: <408071.r2848373966@nixpkgs.nixlore.dev>
In-Reply-To: <408071@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071#pullrequestreview-2848373966
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It feels like that the changes do not agree with the commit message.

Try to split it into different commits like:
1. add yourself to maintainers
2. avoid with lib;
3. use finalAttrs
4. add updateScript
5. enable installCheck
