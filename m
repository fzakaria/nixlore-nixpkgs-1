From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGis fails to start with an exception
Date: Mon, 16 Sep 2024 11:48:04 +0000
Message-ID: <341351.c2352694452@nixpkgs.nixlore.dev>
In-Reply-To: <341351@nixpkgs.nixlore.dev>
References: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351#issuecomment-2352694452
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this looks look like a GPU drivers problem. As said above nixGL should fix that. https://geospatial-nix.today/ has built in support for nixGL (enable openGL in OTHER tab).
