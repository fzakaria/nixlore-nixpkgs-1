From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Thu, 03 Jul 2025 11:19:50 +0000
Message-ID: <355616.c3031899093@nixpkgs.nixlore.dev>
In-Reply-To: <355616@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#issuecomment-3031899093
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to support strings with context, but you can choose to document this limitation for the time being.

Yes. I'd limit that for the time beeing. Comparing with `lib.unique` that behavior is kind of unspecified. It seems to propagate the first context and ignore the rest. A proper behavior would be to accumulate the context of all equal items i think.
Lets defer that into another PR, because i don't have a use case for that yet.
