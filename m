From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oterm: crash when creating new chat with `TypeError: OptionList.add_option() got an unexpected keyword argument 'item'`
Date: Tue, 25 Mar 2025 12:27:11 +0000
Message-ID: <392681.c2751093454@nixpkgs.nixlore.dev>
In-Reply-To: <392681@nixpkgs.nixlore.dev>
References: <392681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392681#issuecomment-2751093454
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been identified and fixed upstream but the commit is only in master right now.

https://github.com/ggozad/oterm/issues/199

I'm hoping we can get the fix in a tagged release in time for 25.05
