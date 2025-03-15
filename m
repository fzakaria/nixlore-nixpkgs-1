From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Sat, 15 Mar 2025 19:10:17 +0000
Message-ID: <378980.r2688244439@nixpkgs.nixlore.dev>
In-Reply-To: <378980@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#pullrequestreview-2688244439
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend trying to build from source instead of fetching the AppImage, as it'd help us do things like patch out (security) issues and support more architectures

You can find their build instructions [here](https://github.com/Kvan7/Exiled-Exchange-2/blob/75d96fb4b0c6f7da17f7faa59669e42a23c8e44b/DEVELOPING.md#how-to-build). It seems to be a pretty standard electron app, which we should have good support for

Feel free to ask me any questions -- and don't worry too much if we can get a source build going, this could totally be merged as is!
