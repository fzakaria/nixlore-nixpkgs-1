From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: update dhall and related packages
Date: Tue, 19 Dec 2023 14:28:47 +0000
Message-ID: <275353.c1862862951@nixpkgs.nixlore.dev>
In-Reply-To: <275353@nixpkgs.nixlore.dev>
References: <275353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275353#issuecomment-1862862951
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it depends. We can make an exception for dhall to exclude it from the stackage list generally. Then we need to modify the regex in the stackage update shell script. Or we do it via manual overrides with _x_y_z attributes in configuration-common.nix
