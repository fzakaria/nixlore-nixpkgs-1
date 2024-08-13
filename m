From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix incomplete COSMIC updates
Date: Tue, 13 Aug 2024 17:51:24 +0000
Message-ID: <334399.c2286803099@nixpkgs.nixlore.dev>
In-Reply-To: <334399@nixpkgs.nixlore.dev>
References: <334399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334399#issuecomment-2286803099
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested on x86_64:

- [x] COSMIC Edit
- [x] COSMIC Term
- [x] COSMIC Store : this does not display any data since it is looking for `apt` and `flatpak`
- [ ] COSMIC Settings
