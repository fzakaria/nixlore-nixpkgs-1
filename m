From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Thu, 16 Jan 2025 04:33:42 +0000
Message-ID: <373494.c2594458795@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2594458795
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still testing and making changes to the update script. The spaces/%20 in the mac URLs are causing problems. I'll get it sorted out.

P.S. I keep running into one problem with the Darwin URLs. I'm going to take a fresh look at it in the morning. (I think `sed` is doing the wrong thing when extracting the stem.)
