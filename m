From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Wed, 27 Mar 2024 09:32:49 +0000
Message-ID: <298729.c2022309351@nixpkgs.nixlore.dev>
In-Reply-To: <298729@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#issuecomment-2022309351
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lastly, we will be deprecating all the kf5/plasma5 soonish, so I would just build this for plasma6.

Sadly, this app is still not migrated to qt6, so I don't think that we can compile it with plasma6
