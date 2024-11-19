From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: scipy (test timeout)
Date: Tue, 19 Nov 2024 08:07:21 +0000
Message-ID: <357169.c2484979627@nixpkgs.nixlore.dev>
In-Reply-To: <357169@nixpkgs.nixlore.dev>
References: <357169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357169#issuecomment-2484979627
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I have not used the channels in a long time. The failure is on https://github.com/FliegendeWurst/nixpkgs/commit/161880616a289b09725263aeccf6a54c54d2d66a, though there is no difference to nixpkgs master for this specific package.

I didn't take the prebuilt scipy since I tried enabling strictDeps. (the test timeout occurs with or without strictDeps)
