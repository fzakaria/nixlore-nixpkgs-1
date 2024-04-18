From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ex_doc: 0.32.0 -> 0.32.1
Date: Thu, 18 Apr 2024 16:59:35 +0000
Message-ID: <304402.c2064564574@nixpkgs.nixlore.dev>
In-Reply-To: <304402@nixpkgs.nixlore.dev>
References: <304402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304402#issuecomment-2064564574
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao just a note, this didn't actually work because the minor version also bumped the mix dependencies. So, we needed to update two hashes. I noticed when trying to update Erlang 27-rc2 to rc3.
