From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KdeConnect doesn't work "Library import requires a version"
Date: Fri, 01 Mar 2024 15:48:33 +0000
Message-ID: <292603.c1973424470@nixpkgs.nixlore.dev>
In-Reply-To: <292603@nixpkgs.nixlore.dev>
References: <292603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292603#issuecomment-1973424470
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using Plasma 5 or Plasma 6? If you're using Plasma 5, you need to be using `plasma5Packages.kdeconnect-kde`.
