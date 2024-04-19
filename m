From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update hash for python bootstrap build
Date: Fri, 19 Apr 2024 14:33:52 +0000
Message-ID: <304879.c2066714736@nixpkgs.nixlore.dev>
In-Reply-To: <304879@nixpkgs.nixlore.dev>
References: <304879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304879#issuecomment-2066714736
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The src FOD is cached since the hash wasn't invalidated. We require another staging cycle to update it. The currently ongoing #305152 bumps build to 1.2.1.
