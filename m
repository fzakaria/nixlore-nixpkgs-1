From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-nomad: migrate to new apple-sdk structure, move to by-name
Date: Thu, 07 Nov 2024 00:48:57 +0000
Message-ID: <354071.c2461095743@nixpkgs.nixlore.dev>
In-Reply-To: <354071@nixpkgs.nixlore.dev>
References: <354071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354071#issuecomment-2461095743
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, turns out you don't need to explicitly supply Apple frameworks in BuildInputs anymore as long as you're good with the default SDK. This makes Darwin support so much easier.
