From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: fix runtime dependencies
Date: Sun, 18 Aug 2024 16:26:34 +0000
Message-ID: <334633.c2295317558@nixpkgs.nixlore.dev>
In-Reply-To: <334633@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633#issuecomment-2295317558
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed everything and also removed the `postFixup`, which was doing the wrapping.
