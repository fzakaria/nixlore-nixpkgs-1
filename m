From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-driver: use upstream chromium build
Date: Wed, 14 May 2025 16:50:52 +0000
Message-ID: <383876.c2880910169@nixpkgs.nixlore.dev>
In-Reply-To: <383876@nixpkgs.nixlore.dev>
References: <383876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383876#issuecomment-2880910169
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM!
> 
> But such a change is probably "breaking" in a sense, so maybe lets wait until the 25.05 branch off with a merge?

Browser updates also get backported, so this would leave 25.05 users still with a potentially broken playwright + chromium combo. I would prefer to still get this into 25.05
