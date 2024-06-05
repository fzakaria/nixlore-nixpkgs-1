From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 7.1.1, 6.1.0, versioned packaging
Date: Wed, 05 Jun 2024 20:03:23 +0000
Message-ID: <310815.c2150859171@nixpkgs.nixlore.dev>
In-Reply-To: <310815@nixpkgs.nixlore.dev>
References: <310815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310815#issuecomment-2150859171
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should be split into separate PR's; one PR updating the package from 5.1.0 -> 7.1.1 and one where you suggested versioned packaging. Moreover, you should motivate the PR where you create the versioned packaging, as it is not that common. The typical way would be to use overrideAttrs if another version is needed.
