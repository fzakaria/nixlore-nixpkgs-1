From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: searxng: fails during search query after httpx update
Date: Sat, 08 Feb 2025 15:10:12 +0000
Message-ID: <380351.c2645773707@nixpkgs.nixlore.dev>
In-Reply-To: <380351@nixpkgs.nixlore.dev>
References: <380351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380351#issuecomment-2645773707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

searxng still uses httpx 0.24.* for some reason. Either we use an override or submit an upstream patch.
