From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.4.0 -> 0.4.1
Date: Mon, 28 Oct 2024 20:47:57 +0000
Message-ID: <351270.c2442598002@nixpkgs.nixlore.dev>
In-Reply-To: <351270@nixpkgs.nixlore.dev>
References: <351270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351270#issuecomment-2442598002
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport failed because there's another one that needs to be merged first.

quoting myself:
> We can't update Veilid >= 0.4.0 for 24.05 because of the rust version

so let's not worry about backports.
