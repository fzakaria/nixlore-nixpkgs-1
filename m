From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Hardware enablement policies in nixpkgs
Date: Fri, 05 Apr 2024 03:43:51 +0000
Message-ID: <301541.c2038812316@nixpkgs.nixlore.dev>
In-Reply-To: <301541@nixpkgs.nixlore.dev>
References: <301541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301541#issuecomment-2038812316
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally, I'd like to try to close the "auto generate" profile issue with nixos-generate-config, during the conversation: https://git.numtide.com/numtide/nixos-generate-facts was mentioned.

Just my 2¢, I think this is exactly the "more correct" way to handle sniffing out the hardware, imo, instead of hoping the generated hardware config doesn't deviate with time. The facts *should* be consistent, and if new fact taxonomies are added, can be more easily added to the file that way.
