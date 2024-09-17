From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGis fails to start with an exception
Date: Tue, 17 Sep 2024 08:33:47 +0000
Message-ID: <341351.c2354887263@nixpkgs.nixlore.dev>
In-Reply-To: <341351@nixpkgs.nixlore.dev>
References: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351#issuecomment-2354887263
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I start the shell some kind of massive compilation starts, it goes on for several hours until it exhausts RAM and crashes. I have 16 GB on chip plus 8 GB in swap.

There should be no compilation. Everything should be downloaded from geospatial-nix binary cache. Did you accept it during the first start of geospatial-nix environment (Nix is asking few Yes/No questions) ?
