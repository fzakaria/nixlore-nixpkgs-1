From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] render50: init at 9.2.7
Date: Sat, 31 May 2025 22:52:47 +0000
Message-ID: <411292.r2884676951@nixpkgs.nixlore.dev>
In-Reply-To: <411292@nixpkgs.nixlore.dev>
References: <411292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411292#pullrequestreview-2884676951
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`weasyprint` has been properly disabled on darwin in #412183.
You should now be able to drop `meta.badPlatforms`.
