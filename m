From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers-list: create a field `inactivityReason`
Date: Wed, 19 Jun 2024 18:54:57 +0000
Message-ID: <310759.c2179317404@nixpkgs.nixlore.dev>
In-Reply-To: <310759@nixpkgs.nixlore.dev>
References: <310759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310759#issuecomment-2179317404
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aleksana said
> But self mark as inactive and by others/bot have different meanings. 

Rather than a boolean field, what if we make it `nullOr str`, where the string states the reason? Any string indicates inactivity. The field would also then need to be renamed.
