From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Mon, 27 Nov 2023 09:03:46 +0000
Message-ID: <270121.c1827406663@nixpkgs.nixlore.dev>
In-Reply-To: <270121@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#issuecomment-1827406663
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds — I've seen that pattern too, but I think we should get entirely rid of the name variable then. I've committed your suggestion together with the change where I remove the name variable.
