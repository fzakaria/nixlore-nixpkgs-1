From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx{11,17,19,20,21,22}: fix build when withWebKit is enabled
Date: Thu, 09 May 2024 13:26:23 +0000
Message-ID: <300573.c2102661436@nixpkgs.nixlore.dev>
In-Reply-To: <300573@nixpkgs.nixlore.dev>
References: <300573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300573#issuecomment-2102661436
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently JabRef relies the webkit binary from maven repo. If we can use webkit from nixpkgs, it can improve the security since we can update it by ourselves. Does it affect other packages which don't use webkit?
