From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Add firstAvailableOnHost function
Date: Tue, 07 May 2024 15:37:02 +0000
Message-ID: <304316.r2043546636@nixpkgs.nixlore.dev>
In-Reply-To: <304316@nixpkgs.nixlore.dev>
References: <304316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304316#pullrequestreview-2043546636
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this, because the problem here is that then the platform list is not in sync with the rest of `meta`.  Often when we do this we have distinct implementations with completely different metadata (e.g. udev or iconv).
