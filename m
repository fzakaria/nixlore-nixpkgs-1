From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repart-image: remove --map-root-user flag from unshare
Date: Wed, 29 May 2024 16:11:08 +0000
Message-ID: <314890.c2137786124@nixpkgs.nixlore.dev>
In-Reply-To: <314890@nixpkgs.nixlore.dev>
References: <314890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314890#issuecomment-2137786124
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we don't need unshare at all anymore. We should remove all of util-linux then.
