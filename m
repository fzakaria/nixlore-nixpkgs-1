From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 15:38:51 +0000
Message-ID: <330300.c2254181275@nixpkgs.nixlore.dev>
In-Reply-To: <330300@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#issuecomment-2254181275
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the CI check: if the argument is renamed to `withGui` (shouldn't it be `enableGui` or `withTk` ?), then the condition in the `optionals` should use the new name not the old compatibility parameter.
