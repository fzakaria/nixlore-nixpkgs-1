From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.1 -> 0.18.0
Date: Mon, 08 Apr 2024 05:43:31 +0000
Message-ID: <301743.c2041907788@nixpkgs.nixlore.dev>
In-Reply-To: <301743@nixpkgs.nixlore.dev>
References: <301743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301743#issuecomment-2041907788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is specific to this PR but it seems that typing_extensions is missing from the dep list even though it's present in requirements.txt;

Thanks for signaling this. Indeed it seems to be a mistake.
I added it.
