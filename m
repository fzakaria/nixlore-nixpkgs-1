From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 16:25:55 +0000
Message-ID: <409110.c2895105787@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2895105787
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern (and it may be that it's a silly one) is that some mirrors deliver different contents, and that I, the merger, need to be able to certify that this isn't the case, for each derivation which uses the mirror mechanism. Since these are FODs, I need to use `--check`, and I have to use grepping to find the users. That's the painful part: the manual and one-by-one nature of the business.

I've been tracking the "remove the mirrors" discourse and agree with your take.
