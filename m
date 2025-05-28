From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 11:47:10 +0000
Message-ID: <411709.c2916008597@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916008597
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing check-cherry-picks job is expected, it shows how the output would look like, when somebody did not cherry-pick correctly. Maybe we want to adjust the message slightly to hint at how to cherry-pick correctly, instead?
