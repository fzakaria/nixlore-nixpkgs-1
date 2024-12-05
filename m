From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: restrict media filesystem permissions
Date: Thu, 05 Dec 2024 22:16:03 +0000
Message-ID: <361627.r2483096504@nixpkgs.nixlore.dev>
In-Reply-To: <361627@nixpkgs.nixlore.dev>
References: <361627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361627#pullrequestreview-2483096504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should rather set `serviceConfig.UMask`.
