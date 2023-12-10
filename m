From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sun, 10 Dec 2023 00:43:21 +0000
Message-ID: <270372.c1848797828@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-1848797828
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tests which rely on third party services anywhere in nixpkgs

I didn't even think this was possible. Isn't everything sandboxed?

Also, after looking at this again, the failing commands still return `0` exit status (from the server itself I'm guessing) so I don't think these tests are even working correctly.

It looks like a cool app that could really improve the modding experience on Linux and NixOS especially. Please let me know if/when you pick this back up I would be happy to test it.
