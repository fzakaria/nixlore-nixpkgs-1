From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: fix build by downgrading jdk
Date: Thu, 21 Mar 2024 00:25:51 +0000
Message-ID: <297291.c2010960682@nixpkgs.nixlore.dev>
In-Reply-To: <297291@nixpkgs.nixlore.dev>
References: <297291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297291#issuecomment-2010960682
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sweethome3d was fixed like this (#296392) in the meantime. (Maybe that's a good option for mindustry too?)

It's not the same error, I believe. This build failure is because of a kotlin build error (some API changed in java 21 probably)
