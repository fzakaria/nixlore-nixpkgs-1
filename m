From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: 2.0.2 -> 2.0.3
Date: Fri, 13 Sep 2024 12:19:27 +0000
Message-ID: <341545.c2348822608@nixpkgs.nixlore.dev>
In-Reply-To: <341545@nixpkgs.nixlore.dev>
References: <341545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341545#issuecomment-2348822608
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the old version (2.0.2) doesn't build anymore likely due to https://www.pureref.com/download.php now only list 2.0.3 for download.

I know some packages use alternative download source to avoid this kind of situation but that's not appropriate for PureRef because it's not redistributable, not sure if there is anything else we can do
