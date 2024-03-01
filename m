From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KdeConnect doesn't work "Library import requires a version"
Date: Fri, 01 Mar 2024 15:50:44 +0000
Message-ID: <292603.c1973428549@nixpkgs.nixlore.dev>
In-Reply-To: <292603@nixpkgs.nixlore.dev>
References: <292603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292603#issuecomment-1973428549
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to use `programs.kdeconnect.enable = true;` instead of adding the package like that, just because it should use the correct package based on which version of Plasma you have enabled.
