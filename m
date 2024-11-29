From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add playwright version
Date: Fri, 29 Nov 2024 06:19:48 +0000
Message-ID: <354796.c2507160220@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796#issuecomment-2507160220
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im on darwin and so i couldnt test this properly since chromium isnt available.
This should work with just adding chromium.
Most likely some environment variable needs to be set in a certain way.
The aider code needs to be checked, its probably trying to do more.
In the 0.65 update to prevent the update prompt it was a matter of setting an environment variable. I imagine its something similar in this casw, but more digging needs to be done.
