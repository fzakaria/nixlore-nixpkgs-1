From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 09 Oct 2025 07:45:07 +0000
Message-ID: <394444.c3384571619@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3384571619
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still a big list of software that's broken by the in-place upgrade from cmake 3.x to 4.x: https://github.com/NixOS/nixpkgs/issues/445447.

I'm not happy about it. Why couldn't cmake4 be added without making it the default? Or even make it the default, but keep cmake3 for the software that still need it? Who benefit from this change?
