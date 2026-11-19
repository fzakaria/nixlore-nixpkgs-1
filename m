From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stalwart_1: load default web interface and spam filter rules from store
Date: Thu, 19 Nov 2026 20:37:37 +0000
Message-ID: <590402.c7021552137@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402#issuecomment-7021552137
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119203737.wbV0JbENU0iMSHkYkXW-z4lXKP-CRfYyD1XcytZJWX8@z>

> I am wondering though, what happens to existing installations when we default this to true?
> 
> stalwart likes to save stuff like paths in its database, so i think this will only work for new installs not sure if we can do anything about it though
> 
> this could also mean that future updates (path changes) will not take any effect, we may need to use a stable path and update the link

Second this, we need to handle this in the nixos module instead of hard coding the path into the binary.
