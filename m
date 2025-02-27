From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Thu, 27 Feb 2025 17:34:25 +0000
Message-ID: <383276.c2688650750@nixpkgs.nixlore.dev>
In-Reply-To: <383276@nixpkgs.nixlore.dev>
References: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276#issuecomment-2688650750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.home-assistant.extraComponents`

You probably configured some components in the UI that aren't listed in there.
