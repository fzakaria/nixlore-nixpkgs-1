From: "Jamalam360" <Jamalam360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Mon, 07 Oct 2024 14:06:26 +0000
Message-ID: <340558.c2397035438@nixpkgs.nixlore.dev>
In-Reply-To: <340558@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#issuecomment-2397035438
X-GitHub-Login: Jamalam360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to remove the tokens option since I didn't think it made sense to be managed declaratively. It's just the `keyPassword` issue that needs resolving now, still not sure how.
