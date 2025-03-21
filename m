From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: default to Valkey
Date: Fri, 21 Mar 2025 07:59:50 +0000
Message-ID: <391514.c2742613011@nixpkgs.nixlore.dev>
In-Reply-To: <391514@nixpkgs.nixlore.dev>
References: <391514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391514#issuecomment-2742613011
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that we'd need to update all the existing NixOS modules that refer to `services.redis`, and they also have option names that mention Redis in many cases, so it's just a lot of menial work.
