From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update fontconfig propagatedBuildInputs
Date: Mon, 13 May 2024 07:35:29 +0000
Message-ID: <311273.c2106857591@nixpkgs.nixlore.dev>
In-Reply-To: <311273@nixpkgs.nixlore.dev>
References: <311273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311273#issuecomment-2106857591
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This definitely needs to go into staging, and I don't think the change (at least with the description you've provided) is appropriate. Packages depending on `expat` should specify that dependency themselves.
