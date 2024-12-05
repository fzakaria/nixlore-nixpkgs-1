From: "npulidomateo" <npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typora: fix
Date: Thu, 05 Dec 2024 23:08:08 +0000
Message-ID: <362036.c2521680256@nixpkgs.nixlore.dev>
In-Reply-To: <362036@nixpkgs.nixlore.dev>
References: <362036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362036#issuecomment-2521680256
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark I checked again and Typora seems to create `TYPORA_CONFIG_DIR` already with write permission, so we only need to address `TYPORA_DICT_DIR`. I just tested it and `chmod 755 "$TYPORA_DICT_DIR"` already seems to work so `777` might be overkill?

Thanks again and good night!
