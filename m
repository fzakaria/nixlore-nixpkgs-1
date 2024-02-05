From: "mstrangfeld" <mstrangfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The UI of Spotify doesn't work (it shows a black screen)
Date: Mon, 05 Feb 2024 07:05:17 +0000
Message-ID: <285629.c1926347302@nixpkgs.nixlore.dev>
In-Reply-To: <285629@nixpkgs.nixlore.dev>
References: <285629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285629#issuecomment-1926347302
X-GitHub-Login: mstrangfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use Wayland and had the same problem. Deleting the `.cache/spotify` directory worked for me, so it's definitely not a Wayland problem.
