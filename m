From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: fix update script
Date: Fri, 10 Nov 2023 06:08:25 +0000
Message-ID: <266455.c1805155230@nixpkgs.nixlore.dev>
In-Reply-To: <266455@nixpkgs.nixlore.dev>
References: <266455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266455#issuecomment-1805155230
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this (manually tweaking NEW_VERSION to "4.38.0-beta3", as we discussed on Matrix), and it works great!

Kudos also on the change to substituteInPlace instead of a patch file, I wouldn't have thought of that.
