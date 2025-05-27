From: "h4rldev" <h4rldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Tue, 27 May 2025 06:18:22 +0000
Message-ID: <411069.c2911238353@nixpkgs.nixlore.dev>
In-Reply-To: <411069@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#issuecomment-2911238353
X-GitHub-Login: h4rldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would adding cmake to buildInputs and letting it do its thing sort this? (Slightly hoping that it would generate pkg-config and cmake config files while it's at it)

It's only a header, so you don't really need cmake to make a .pc file
I've done something similar though arguably ugly here: [nicbarker/clay/pull/418](https://github.com/nicbarker/clay/pull/418/commits/7e39600a073e81f375280a165c04758c778bcb45#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0R142)
