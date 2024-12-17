From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: fix broken links in assertions
Date: Tue, 17 Dec 2024 16:13:36 +0000
Message-ID: <365642.r2509379723@nixpkgs.nixlore.dev>
In-Reply-To: <365642@nixpkgs.nixlore.dev>
References: <365642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365642#pullrequestreview-2509379723
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should use versioned link if possible. (This 25.0.6 version number comes from https://www.keycloak.org/archive/documentation-25.0.html, I'd expect it to be available around for a while)
