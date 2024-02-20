From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.18.3 -> 0.19.0
Date: Tue, 20 Feb 2024 20:46:16 +0000
Message-ID: <290190.c1955052145@nixpkgs.nixlore.dev>
In-Reply-To: <290190@nixpkgs.nixlore.dev>
References: <290190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290190#issuecomment-1955052145
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to need `darwin.apple_sdk.frameworks.SystemConfiguration`, added it and pushed, let's see if it builds overnight.
