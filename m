From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Wed, 08 Oct 2025 19:38:57 +0000
Message-ID: <380731.c3382969755@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3382969755
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tested it, and it works like a charm with your code : `oct. 08 21:05:23 jonquille beszel-agent[149083]: 2025/10/08 21:05:23 DEBUG Containers data="[0xc000210850 0xc0001143f0 0xc0001b7030 0xc0001b70a0 0xc000210bd0 0xc000390460]"`

Glas to hear it worked!

> I also tested to set `SupplementaryGroups = [ ];` and the value is just ignored in the systemd service, so perfect!

Awesome! @BonusPlay could you implement the small snippet? Sorry for bothering you so much with these changes.

> Just maybe to anticipate, with the pr [henrygd/beszel#1153](https://github.com/henrygd/beszel/pull/1153) we will probably have the same issue but for systemd rights.

Good to know, but we can take care of that when the time comes I guess. Let's get this module into master before 25.11 is being finalised! 

@SuperSandro2000 you got any recommendations what else to change here so we can make changes on time?
