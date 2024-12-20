From: "Razboy20" <Razboy20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich not able to be acessed outside the localhost
Date: Fri, 20 Dec 2024 23:37:06 +0000
Message-ID: <366934.c2557883997@nixpkgs.nixlore.dev>
In-Reply-To: <366934@nixpkgs.nixlore.dev>
References: <366934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366934#issuecomment-2557883997
X-GitHub-Login: Razboy20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kidplayer666 rather than host="localhost", use host="0.0.0.0" to have Immich bind to all addresses.
