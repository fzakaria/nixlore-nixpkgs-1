From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daisyUI: Init at 4.9.0
Date: Mon, 03 Feb 2025 21:59:12 +0000
Message-ID: <300231.c2632191125@nixpkgs.nixlore.dev>
In-Reply-To: <300231@nixpkgs.nixlore.dev>
References: <300231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300231#issuecomment-2632191125
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I see the point of having this library as a package in NixOS. In general, if a JS program needs this, it's installed in the project itself(in the package.json file), so having this is redundant. In general, node libraries are not great inside nixpkgs from a user-experience perspective.
