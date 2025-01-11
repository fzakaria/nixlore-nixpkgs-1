From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiddify-app: fix incorrect license
Date: Sat, 11 Jan 2025 16:51:36 +0000
Message-ID: <370943.c2585333840@nixpkgs.nixlore.dev>
In-Reply-To: <370943@nixpkgs.nixlore.dev>
References: <370943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370943#issuecomment-2585333840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And even then it should be a proper backport commit here, that means a cherry-pick with `-x`, so that it can be confirmed by the cherry-pick CI job as well.
