From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron*: mark older versions as EOL
Date: Wed, 12 Jun 2024 13:27:01 +0000
Message-ID: <319252.c2163009880@nixpkgs.nixlore.dev>
In-Reply-To: <319252@nixpkgs.nixlore.dev>
References: <319252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319252#issuecomment-2163009880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 28 is also EOL now

That's an arbitrary decision we can also delay by a week or two with no hard drawbacks. It only becomes a problem if we delay it for a long time.

Having to compile electron is a hard drawback and most people cannot even do that or it becomes an unreasonable hard and unjustifiable burden just to have that EOL version up to date.

Also that build failure seems to be just a gcc warning being treated as error. We can ignore that.
