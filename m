From: "TonyBostonTB" <TonyBostonTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog rootPasswordSha2 never works, no login possible
Date: Sun, 25 Aug 2024 10:22:09 +0000
Message-ID: <336972.c2308767152@nixpkgs.nixlore.dev>
In-Reply-To: <336972@nixpkgs.nixlore.dev>
References: <336972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336972#issuecomment-2308767152
X-GitHub-Login: TonyBostonTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to add that we might have an issue already because only "opensearch 2.16.0" is available as a nixpkgs but Graylog Docs say one should not use this version as it breaks graylog: https://go2docs.graylog.org/current/downloading_and_installing_graylog/installing_graylog.html

I would like to add the opensearch nixpkg maintainer to this issue but I'm not sure who that is. Maybe @shyim ?
