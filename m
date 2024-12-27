From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.18.3 -> 0.18.4
Date: Fri, 27 Dec 2024 00:44:09 +0000
Message-ID: <368447.c2563199203@nixpkgs.nixlore.dev>
In-Reply-To: <368447@nixpkgs.nixlore.dev>
References: <368447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368447#issuecomment-2563199203
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cypherpunk2140 @prusnak

My new testing workflow for lnd is to connect with ZEUS Version v0.9.4-beta2 and confirm that the Node Info screen shows:
  - [✅] Implementation Version: `0.18.4-beta commit=`
  - [✅] Synced to Chain: `True`
  - [✅] Synced to Graph: `True`
  - [✅] Block Height: 876514

tested lnd backend: bitcoind v28
