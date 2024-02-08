From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The UI of Spotify doesn't work (it shows a black screen)
Date: Thu, 08 Feb 2024 12:03:16 +0000
Message-ID: <285629.c1933972333@nixpkgs.nixlore.dev>
In-Reply-To: <285629@nixpkgs.nixlore.dev>
References: <285629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285629#issuecomment-1933972333
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use Wayland and had the same problem. Deleting the `.cache/spotify` directory worked for me, so it's definitely not a Wayland problem.

Can confirm. I don't use Wayland either. But deleting the `.cache/spotify` folder fixed the issue.
