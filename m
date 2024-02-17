From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: 25.2 -> 25.3
Date: Sat, 17 Feb 2024 15:48:09 +0000
Message-ID: <289224.c1950240606@nixpkgs.nixlore.dev>
In-Reply-To: <289224@nixpkgs.nixlore.dev>
References: <289224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289224#issuecomment-1950240606
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't mark it as broken, it is going to show as unhandled broken builds in CI/Hydra. Also causing unnecessary builds. So because it is broken, it is necessary to open an issue to track the fix at nixpkgs. Phew... I know. What a bureaucracy.

Sorry having to annoy you with these things.

Something like this could work:
![image](https://github.com/NixOS/nixpkgs/assets/5861043/9b42dda5-52c2-443d-81b2-077a7e6afd45)

But there may exist a better way to do this. [But I don't have a better suggestion yet.]

Missing from my code:
 - Adding a comment to clarify issue.
   - And with reference of the tracking issue.
     - Which requires to open an issue to track breakage. (Which centralizes conversation of such solution.)

So, kirillrdy is right in his questioning. Because we were not handling the breakage. In fact, because master is broken for this test, whoever upgraded the package first should have marked it broken. Now we have to.
