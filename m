From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Thu, 30 Nov 2023 09:01:09 +0000
Message-ID: <266868.c1833353500@nixpkgs.nixlore.dev>
In-Reply-To: <266868@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#issuecomment-1833353500
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking this on. I understand that getting it building is the first step, but please note that we will need at least the frameworks to still exist in their qt5 versions and be installed with their qt6 counterparts as well as having corresponding module support in order to run software not yet ported to qt6/plasma6. 

I created a "Plasma 6" project so we can get an overview of the work and this way you don't have to do it all yourself! ;-)
