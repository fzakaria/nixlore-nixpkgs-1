From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.debugpy: init at 2023.3.13121011
Date: Mon, 29 Apr 2024 20:49:53 +0000
Message-ID: <307453.c2083638471@nixpkgs.nixlore.dev>
In-Reply-To: <307453@nixpkgs.nixlore.dev>
References: <307453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307453#issuecomment-2083638471
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carlthome Always squash commits after making changes. For this kind of update, per package it's ideal a single commit. Unless you are doing some unusual changes such as extra formatting, which should be separate.

Also, please execute [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style) from nixos-unstable.
Then, you are going to realize that at: `version = "0.14.2024032901"; # compatible with vscode 1.88.1`
There is an extra space that shouldn't be there.

I've opened a PR for fixing the nixfmt issue. It was not caused by you. But I need someone to approve it.

#307848
