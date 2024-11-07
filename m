From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: only rewrite old SDK paths
Date: Thu, 07 Nov 2024 16:52:32 +0000
Message-ID: <353383.c2462753265@nixpkgs.nixlore.dev>
In-Reply-To: <353383@nixpkgs.nixlore.dev>
References: <353383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353383#issuecomment-2462753265
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @lilyinstarlight for the pointer: it was removed because of a Python eval error on staging-next. Once that’s fixed, Zig and a bunch of other stuff that got dropped should be part of the eval after that on staging-next.
