From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 27 Oct 2023 08:42:54 +0000
Message-ID: <263295.c1782531864@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-1782531864
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it's bad, but in my opinion the cure is worse.

At the very least, you should add a proper release note that describes what actually happens to people's configs.
(The changed line doesn't mean much to hardly anyone)

Maybe I'm wrong. Maybe others agree it's good enough? Feel free to discuss with others and reach a decision.

EDIT: ping me if you need me.
