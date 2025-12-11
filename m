From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/windowManager.*: remove with lib, add package option
Date: Thu, 11 Dec 2025 22:59:40 +0000
Message-ID: <406398.r3569645812@nixpkgs.nixlore.dev>
In-Reply-To: <406398@nixpkgs.nixlore.dev>
References: <406398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406398#pullrequestreview-3569645812
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since we are using `cfg.package`, now, maybe `lib.getExe` could be also applied everywere?
