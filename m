From: "zshipko" <zshipko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: 0.1.0 -> 0.3.8
Date: Sat, 30 Dec 2023 15:16:46 +0000
Message-ID: <277606.c1872546665@nixpkgs.nixlore.dev>
In-Reply-To: <277606@nixpkgs.nixlore.dev>
References: <277606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277606#issuecomment-1872546665
X-GitHub-Login: zshipko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up having to remove the call to `makeBinaryWrapper` since the `prefix` argument isn't valid for all commands. Otherwise I think the suggestions have all been accounted for.
