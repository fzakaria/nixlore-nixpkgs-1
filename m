From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird{,-unwrapped}: drop
Date: Fri, 25 Oct 2024 19:53:34 +0000
Message-ID: <351205.c2438683113@nixpkgs.nixlore.dev>
In-Reply-To: <351205@nixpkgs.nixlore.dev>
References: <351205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351205#issuecomment-2438683113
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m happy to revert that if it’s desired. It seems mostly harmless to me to exposed the patched library (could be useful for testing?) and arguably it’s a semi‐public interface, but I also see the argument for removing it if it’s no longer necessary. Will leave the judgement call to the people who do the work on these packages whether I should include the revert in this PR.
