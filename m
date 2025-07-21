From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: modWine fails due to missing setInternalProtonVars and DNPROTON detection broken
Date: Mon, 21 Jul 2025 21:03:33 +0000
Message-ID: <424257.c3098911682@nixpkgs.nixlore.dev>
In-Reply-To: <424257@nixpkgs.nixlore.dev>
References: <424257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424257#issuecomment-3098911682
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try explicitly setting Proton version in `Properties` -> `Compatibility`?
Do you see your Proton version mentioned anywhere in steamtinkerlaunch gui?
