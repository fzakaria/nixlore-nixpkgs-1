From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Thu, 03 Dec 2026 05:50:06 +0000
Message-ID: <587564.c7369163885@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#issuecomment-7369163885
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203055006.xEvE9UJq5Iiz_JjWci1OFhOcwIVsINpcXV1QBHmj3Z8@z>

So we just always create an empty modules output now? Wouldn't it be better to make things that need to care about modules just check for `isModular`?
