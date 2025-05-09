From: "msbence" <msbence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: workaround incompatible pointer types
Date: Fri, 09 May 2025 18:33:07 +0000
Message-ID: <405643.c2867574672@nixpkgs.nixlore.dev>
In-Reply-To: <405643@nixpkgs.nixlore.dev>
References: <405643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405643#issuecomment-2867574672
X-GitHub-Login: msbence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @phaer for taking a look at this PR! Yes, I saw the proposed patch, but I decided not to go that route as the cause of the failing build is not related to nix, but actually an upstream issue. The ideal solution would be to fix upstream, but for the time being I thought adding this flag is a non-invasive workaround.
(I am also happy to incorporate the patch at nix-level if you think that is a better course of action.)
