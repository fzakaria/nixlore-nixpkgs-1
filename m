From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add default SASL mechanisms when using `cyrus-sasl-xoauth2`
Date: Thu, 18 Apr 2024 08:50:49 +0000
Message-ID: <304658.c2063358966@nixpkgs.nixlore.dev>
In-Reply-To: <304658@nixpkgs.nixlore.dev>
References: <304658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304658#issuecomment-2063358966
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

Given that that fixes the problem which caused the default to be false, maybe we can default it to true again now?
