From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Fri, 25 Apr 2025 06:01:52 +0000
Message-ID: <355189.c2829450673@nixpkgs.nixlore.dev>
In-Reply-To: <355189@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#issuecomment-2829450673
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure we should change the default algo of streamLayeredImage. It does work well for certain use cases and users might be relying on it.
