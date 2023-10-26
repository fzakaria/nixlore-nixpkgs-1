From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.keyutils
Date: Thu, 26 Oct 2023 02:07:36 +0000
Message-ID: <263482.c1780302841@nixpkgs.nixlore.dev>
In-Reply-To: <263482@nixpkgs.nixlore.dev>
References: <263482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263482#issuecomment-1780302841
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I was able to rebuild udiskie successfully by changing its `python3` build input (and all respective downstream references) to `python310`, so I'm guessing this might have only surfaced now with the recent cut to python 3.11 (maybe #251878?)
