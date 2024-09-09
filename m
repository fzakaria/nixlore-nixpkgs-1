From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Mon, 09 Sep 2024 18:27:33 +0000
Message-ID: <339705.c2338807623@nixpkgs.nixlore.dev>
In-Reply-To: <339705@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#issuecomment-2338807623
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe a dependency or some configuration may have been missed as the web view window used for the Spotify login gives the error `TLS support is not available`. Considering how long this release has been out without a bug report upstream, unless I missed it, I believe it is something here.
