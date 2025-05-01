From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: reduce hard dependencies
Date: Thu, 01 May 2025 03:40:39 +0000
Message-ID: <401717.c2844009939@nixpkgs.nixlore.dev>
In-Reply-To: <401717@nixpkgs.nixlore.dev>
References: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717#issuecomment-2844009939
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could create a new top level package alias with different feature flag overloads. Users can already `.override` there desired feature flags for `rpmSupport`, `vulkanSupport`, `waylandSupport`, and `x11Support`. If there's a way to hide some of the others behind their respective `feature` we can add more.
