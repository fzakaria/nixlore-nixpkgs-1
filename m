From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk(darwin): init at 21.0.4-b598.4; jetbrains.jcef(darwin): init at 867
Date: Wed, 23 Apr 2025 13:49:28 +0000
Message-ID: <398564.c2824374768@nixpkgs.nixlore.dev>
In-Reply-To: <398564@nixpkgs.nixlore.dev>
References: <398564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398564#issuecomment-2824374768
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, jdk depends on metal, which is only available in Xcode (#387516, #290808). 

At least I can build jcef without requiring xcode. @Infinidoge can you please take a look?
