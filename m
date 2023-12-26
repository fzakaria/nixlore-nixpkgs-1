From: "Sytten" <Sytten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Caido
Date: Tue, 26 Dec 2023 17:38:40 +0000
Message-ID: <267005.c1869683816@nixpkgs.nixlore.dev>
In-Reply-To: <267005@nixpkgs.nixlore.dev>
References: <267005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267005#issuecomment-1869683816
X-GitHub-Login: Sytten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Developer here, we have a team member on nixos that can help. We will coordinate on discord to make it happen. Down the line we will likely push new releases within our release pipeline but we are happy to let the community support it for the time being.
To retrieve the latest release links you can call `GET https://api.caido.io/releases/latest`.
The seemingly random part of the file name is the first bytes of the sha256 of the file.
I can make official full checksum a thing for sure, what is the expected format usually?
