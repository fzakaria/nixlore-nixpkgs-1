From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: set `meta.mainProgram`
Date: Sat, 18 May 2024 18:20:37 +0000
Message-ID: <312448.c2118908970@nixpkgs.nixlore.dev>
In-Reply-To: <312448@nixpkgs.nixlore.dev>
References: <312448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312448#issuecomment-2118908970
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described above, I was not aware there were other binaries since I didn't check the contents of the package.

Now that I am aware of this, it seems reasonable to leave `meta.mainProgram` unset.
