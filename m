From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: add darwin-aliases.nix
Date: Wed, 27 Mar 2024 01:54:39 +0000
Message-ID: <299360.c2021779104@nixpkgs.nixlore.dev>
In-Reply-To: <299360@nixpkgs.nixlore.dev>
References: <299360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299360#issuecomment-2021779104
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the MoltenVK move. I’ll do it as part of the 1.2.8 update once this is merged (or post update depending on timing). It was causing the `by-name` check to fail due to using `apple_sdk_11_0.callPackage`. Unfortunately, switching it to use `overrideSDK` would cause rebuilds (defeating the goal of doing this PR without rebuilds).
