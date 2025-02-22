From: "v-ji" <v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.atproto: init at 0.0.59
Date: Sat, 22 Feb 2025 10:45:13 +0000
Message-ID: <383978.c2676142938@nixpkgs.nixlore.dev>
In-Reply-To: <383978@nixpkgs.nixlore.dev>
References: <383978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383978#issuecomment-2676142938
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thank you for your feedback! I’ve removed `with lib;` and replaced `rev`. I think `fetchPypi` is necessary in this case (see above)
