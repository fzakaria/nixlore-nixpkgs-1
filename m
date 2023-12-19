From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: update dhall and related packages
Date: Tue, 19 Dec 2023 11:55:04 +0000
Message-ID: <275353.c1862622171@nixpkgs.nixlore.dev>
In-Reply-To: <275353@nixpkgs.nixlore.dev>
References: <275353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275353#issuecomment-1862622171
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait. You manually updated the stackage.yaml. That will get overwritten by our next bump. But because that will be the update to LTS-22, this is an acceptable solution in this case. Just note that we will probably need some kind of fix again then.
