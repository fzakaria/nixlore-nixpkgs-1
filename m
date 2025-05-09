From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: move General.UseDefaultInterface to DriverQuirks.DefaultInterface
Date: Fri, 09 May 2025 04:32:37 +0000
Message-ID: <397001.c2865067391@nixpkgs.nixlore.dev>
In-Reply-To: <397001@nixpkgs.nixlore.dev>
References: <397001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397001#issuecomment-2865067391
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO the breakage/churn from adding an error message is worth it over the chance of iwd doing something weird

agreed, and the latest push has the addition of an assertion that should accomplish that goal.
