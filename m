From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netlify-cli: 17.38.0 -> 18.0.0
Date: Wed, 15 Jan 2025 08:15:22 +0000
Message-ID: <373752.c2591902129@nixpkgs.nixlore.dev>
In-Reply-To: <373752@nixpkgs.nixlore.dev>
References: <373752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373752#issuecomment-2591902129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests succeed, `netlify deploy` works in test deployment.

Was still unable to build with `nodejs_22`, so we're sticking to `_20` for now.
