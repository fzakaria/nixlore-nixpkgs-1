From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 08 Apr 2025 19:59:17 +0000
Message-ID: <287923.c2787526041@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2787526041
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The basic tests were failing currently because the default for `serverConfig` is no longer there. I set the default to `{ }` and changed subsequent `mkIf`'s, checking if `serverConfig` is set, accordingly . Additionally fixed some nits mentioned by [eclairevoyant](https://github.com/eclairevoyant) and fixed a value conflict in the test. See https://github.com/fsnkty/nixpkgs/pull/3
