From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Fri, 07 Feb 2025 16:17:17 +0000
Message-ID: <366190.c2643377704@nixpkgs.nixlore.dev>
In-Reply-To: <366190@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#issuecomment-2643377704
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After deploying this, the bird process keeps crashing on several of my routers

Within ~5min, I've seen the bird process crash with SIGABRT 27 times:

16x `Withdrawn route never seen before`
8x `Assertion '!rt_export_feed_active(&c->reimporter)' failed at nest/proto.c:756`
2x `Assertion 'rt_export_get_state(&c->out_req) == TES_DOWN' failed at nest/proto.c:755`
1x `Assertion '!old' failed at nest/rt-table.c:1510`
