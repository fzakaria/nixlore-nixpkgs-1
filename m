From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 17:02:07 +0000
Message-ID: <353513.c2457717591@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2457717591
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have any options to not commit a 70k lines json? 😅

It seems like the content is trivial too.
Could it be possible to compute the content as good as possible during the build if this file is needed. 
I guess it is there for maintaining custom redirects. But it should be possible to only maintain what actually needs to be customized.
