From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: include dart SDK builder by default
Date: Fri, 20 Sep 2024 20:03:42 +0000
Message-ID: <343337.c2364535380@nixpkgs.nixlore.dev>
In-Reply-To: <343337@nixpkgs.nixlore.dev>
References: <343337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343337#issuecomment-2364535380
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm 99% sure Flutter needs it's own Dart SDK.

Somewhat rhetorical question:
Yes, but wouldn't that be covered by the linked code? 

`flutter: buildDartApplication.override { dart = flutter; };`

I would think so, but it's evidently not true. 😅
