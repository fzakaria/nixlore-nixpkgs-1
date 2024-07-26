From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: customComponents must use buildHomeAssistantComponent
Date: Fri, 26 Jul 2024 13:55:06 +0000
Message-ID: <330152.c2252827422@nixpkgs.nixlore.dev>
In-Reply-To: <330152@nixpkgs.nixlore.dev>
References: <330152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330152#issuecomment-2252827422
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does. It currently expects one at `$out/custom_components/*/manifest.json`, which needs overhauling as well.
