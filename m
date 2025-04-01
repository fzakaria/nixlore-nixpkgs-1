From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump actions/create-github-app-token from 1.11.7 to 1.12.0
Date: Tue, 01 Apr 2025 19:48:21 +0000
Message-ID: <394892.r2733895394@nixpkgs.nixlore.dev>
In-Reply-To: <394892@nixpkgs.nixlore.dev>
References: <394892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394892#pullrequestreview-2733895394
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1.12.0 allows getting more fine-grained tokens by explicitly specifying the privileges needed. We should look into that and see whether that makes sense for us to use.

No other fixes or so, thus blocking so that we don't forget to check that.
