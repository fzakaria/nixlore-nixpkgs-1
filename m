From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 01 Mar 2024 14:26:33 +0000
Message-ID: <280326.c1973298996@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1973298996
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cronyakatsuki its not `nouveau.config=NvGspRM=1` it is `nouveau.config=NvGspRm=1`
also we have the exact same gpu so yeah it should work
