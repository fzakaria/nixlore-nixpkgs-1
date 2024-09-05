From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fiona: 1.9.6 -> 1.10.0
Date: Thu, 05 Sep 2024 08:31:11 +0000
Message-ID: <339443.c2330925487@nixpkgs.nixlore.dev>
In-Reply-To: <339443@nixpkgs.nixlore.dev>
References: <339443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339443#issuecomment-2330925487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that commits for python packages shouldn't be prefixed by the current set (`python312Packages`) ?

This seems to be the case: https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines

> Commit names of Python libraries should reflect that they are Python libraries, so write for example `python311Packages.numpy: 1.11 -> 1.12`. It is highly recommended to specify the current default version to enable automatic build by ofborg.
