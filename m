From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Wed, 08 Oct 2025 19:08:39 +0000
Message-ID: <380731.c3382858351@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3382858351
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it, and it works like a charm with your code : 
`oct. 08 21:05:23 jonquille beszel-agent[149083]: 2025/10/08 21:05:23 DEBUG Containers data="[0xc000210850 0xc0001143f0 0xc0001b7030 0xc0001b70a0 0xc000210bd0 0xc000390460]"`

I also tested to set `SupplementaryGroups = [ ];` and the value is just ignored in the systemd service, so perfect!

Just maybe to anticipate, with the pr https://github.com/henrygd/beszel/pull/1153 we will probably have the same issue but for systemd rights.
