From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Fri, 03 Jan 2025 13:48:06 +0000
Message-ID: <370473.c2569247601@nixpkgs.nixlore.dev>
In-Reply-To: <370473@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#issuecomment-2569247601
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My PR to baikal about readonly install has been merged (https://github.com/sabre-io/Baikal/pull/1270), so I make PR to nixpkgs. Now users can set `BAIKAL_PATH_CONFIG` and `BAIKAL_PATH_SPECIFIC` to run it. However, baikal haven't updating the doc.

I can add a module later (currently it only exists in my nixos configuration).

Should this PR be merged before a module is made? @aucub
