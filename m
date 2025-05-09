From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: move General.UseDefaultInterface to DriverQuirks.DefaultInterface
Date: Fri, 09 May 2025 04:16:17 +0000
Message-ID: <397001.c2865049434@nixpkgs.nixlore.dev>
In-Reply-To: <397001@nixpkgs.nixlore.dev>
References: <397001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397001#issuecomment-2865049434
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I’d personally lead towards an error (assertion), yeah — this is a small enough case that anyone who is overriding this setting can just change it. IMO the breakage/churn from adding an error message is worth it over the chance of iwd doing something weird.
