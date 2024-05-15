From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: build with private components, adjust license
Date: Wed, 15 May 2024 12:04:23 +0000
Message-ID: <311924.c2112348267@nixpkgs.nixlore.dev>
In-Reply-To: <311924@nixpkgs.nixlore.dev>
References: <311924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311924#issuecomment-2112348267
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christoph-heiss Draft for now because I wanted to get your opinion on this: Instead of updating the `floorp` package to include the new unfree redistributable license, an alternative approach would be to add a new `floorp-unfree` package that includes these components.

My initial thoughts were that including them in the core `floorp` package probably makes more sense, since I'd wager Workspaces are one of the main reason why someone might choose Floorp over vanilla Firefox. Thoughts?
