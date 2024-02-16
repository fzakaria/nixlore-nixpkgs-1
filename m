From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Fri, 16 Feb 2024 23:32:46 +0000
Message-ID: <286368.c1949483099@nixpkgs.nixlore.dev>
In-Reply-To: <286368@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#issuecomment-1949483099
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I don't see a reason that `svg-flatten` shouldn't be able to build on darwin, let me see if I can fix it by twiddling with the build flags...~~

Couldn't get it working on darwin, making it linux specific.
