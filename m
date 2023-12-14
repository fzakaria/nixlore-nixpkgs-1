From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nullmailer: be flexible about time related types
Date: Thu, 14 Dec 2023 00:05:46 +0000
Message-ID: <272910.c1854880646@nixpkgs.nixlore.dev>
In-Reply-To: <272910@nixpkgs.nixlore.dev>
References: <272910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272910#issuecomment-1854880646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use the changed options in my configs, but the change looks reasonable.

I've set sendtimeout in the past to discard mails that cannot be delivered. When testing things I got a few that where seemingly stuck forever.
