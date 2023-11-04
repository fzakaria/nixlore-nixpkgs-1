From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 18:17:57 +0000
Message-ID: <265358.c1793512664@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1793512664
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't sway using rtkit fix the issues?

They didn't like the idea of having dbus in sway, search for original PR for adding cap_sys_nice support in sway.
