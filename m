From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.11
Date: Tue, 19 Dec 2023 09:38:16 +0000
Message-ID: <275227.c1862424182@nixpkgs.nixlore.dev>
In-Reply-To: <275227@nixpkgs.nixlore.dev>
References: <275227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275227#issuecomment-1862424182
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so this can also be worked around by recreating the mongo database after upgrading mongodb as per https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-1861403441
