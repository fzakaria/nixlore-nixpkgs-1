From: "dsaul" <dsaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Flutter Android builds with Gradle 8.9+
Date: Mon, 16 Jun 2025 20:41:10 +0000
Message-ID: <412907.c2978062934@nixpkgs.nixlore.dev>
In-Reply-To: <412907@nixpkgs.nixlore.dev>
References: <412907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412907#issuecomment-2978062934
X-GitHub-Login: dsaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, should this PR be backported? Flutter 3.32 is present in 25.05 and, as far as I can see, this bug should also be present there...

I can confirm myself running 25.05 that this is a blocker for me, if there is any chance of this being backported I'd say go for it!
