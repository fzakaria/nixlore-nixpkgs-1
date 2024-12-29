From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: browser login redirect
Date: Sun, 29 Dec 2024 11:26:38 +0000
Message-ID: <338413.c2564693365@nixpkgs.nixlore.dev>
In-Reply-To: <338413@nixpkgs.nixlore.dev>
References: <338413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338413#issuecomment-2564693365
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@speed2exe please fix the merge conflict.

Other than that, this is the correct solution. @DarkOnion0 the MimeType key found within the `.desktop` files indicate the MIME Types that an application knows how to handle. No need for a NixOS module, please see the [specification](https://specifications.freedesktop.org/desktop-entry-spec/0.9.5/mime-types.html) for more details.
