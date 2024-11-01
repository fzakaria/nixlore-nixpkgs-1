From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: switch to apple-sdk_15
Date: Fri, 01 Nov 2024 18:55:20 +0000
Message-ID: <352623.c2452421151@nixpkgs.nixlore.dev>
In-Reply-To: <352623@nixpkgs.nixlore.dev>
References: <352623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352623#issuecomment-2452421151
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think that’s a janky check for SDK version. Theoretically it would build on an older SDK version, but given that they’ve added functionality for newer ones, there’s no reason to.

I’m thinking we’re going to need docs about this whole “maximum of minimums” thing in terms of what a higher SDK version means and how availability checks work 🤔
