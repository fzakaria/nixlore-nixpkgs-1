From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: enable TLS verification when credentials are used
Date: Sun, 13 Oct 2024 13:40:48 +0000
Message-ID: <344000.c2408984964@nixpkgs.nixlore.dev>
In-Reply-To: <344000@nixpkgs.nixlore.dev>
References: <344000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344000#issuecomment-2408984964
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably should enable the TLS verification in all cases (like it is the case for fetchgit) but doing it this way allows us to quickly provide a fix for the main issue.

Do we still plan to do that?
