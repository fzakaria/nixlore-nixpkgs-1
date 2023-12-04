From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: 5.4.0 -> 0.0.1-beta.2
Date: Mon, 04 Dec 2023 18:52:21 +0000
Message-ID: <271952.c1839269310@nixpkgs.nixlore.dev>
In-Reply-To: <271952@nixpkgs.nixlore.dev>
References: <271952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271952#issuecomment-1839269310
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that only having the `Security` framework added made it compile...
Though, from the previous error message, I saw that it used `-framework Security -framework CoreFoundation`, so maybe `CoreFoundation` is also needed?
It's probably fine, but I'd be happy if it was tested
