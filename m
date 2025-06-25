From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:37:39 +0000
Message-ID: <419878.c3004816081@nixpkgs.nixlore.dev>
In-Reply-To: <419878@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#issuecomment-3004816081
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All CI changes are always backported. Otherwise we run into merge conflicts quickly, we have been there. That's why we have automated adding the backport label as well, to make sure we never forget.
