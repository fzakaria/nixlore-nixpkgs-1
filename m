From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash: reinit at 1.18.0
Date: Thu, 19 Sep 2024 02:09:32 +0000
Message-ID: <342715.r2314243442@nixpkgs.nixlore.dev>
In-Reply-To: <342715@nixpkgs.nixlore.dev>
References: <342715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342715#pullrequestreview-2314243442
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we can grab it from software heritage, or another fork, I don't think it will be in a good maintenance status (or even receive any maintenance). Upstream has made it clear that it will no longer continue to develop this software about 9 months ago. If any collaborators would continue to develop, a maintained fork should appear quite soon after that. Nixpkgs is not a graveyard for outdated projects, and we are working hard to phase out those parts.

Of course, if your fork reflects good maintenance and receives a certain amount of attention (Note that there is no standard as of now, but at least they shouldn't be completely absent), we can also consider adding it back. Until then, you can use methods like flakes and NUR to make your package available to people.

On the other hand, other graphical clash clients are using clash-meta as the backend in Nixpkgs. Is there any functional shortcoming between clash-meta and the original clash?
