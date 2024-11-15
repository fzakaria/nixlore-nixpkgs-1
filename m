From: "revam" <revam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 15 Nov 2024 16:49:58 +0000
Message-ID: <350065.c2479419954@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#issuecomment-2479419954
X-GitHub-Login: revam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note that you will need to provide your own tmdb api key in the setting when building from source outside our CD pipeline, and the version number and release channel are currently not set while building the binary in this patch set. See the dockerfile in the server repo, or the GH action(s) in the server repo for how to include them, if desired.
