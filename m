From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python312Packages.celery: disable flaky test
Date: Mon, 11 Nov 2024 09:09:06 +0000
Message-ID: <354728.c2467608062@nixpkgs.nixlore.dev>
In-Reply-To: <354728@nixpkgs.nixlore.dev>
References: <354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354728#issuecomment-2467608062
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperless-ngx is deployed with the linked patch on my server right now. Hexa backported the required patch.

This does not unbreak anyhing anymore. I did miss that this disables a flaky test though which could be useful.
