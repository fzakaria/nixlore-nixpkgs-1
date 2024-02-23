From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 23 Feb 2024 18:04:04 +0000
Message-ID: <262107.c1961768735@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1961768735
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:/ I'm happy to disable more and more, but these errors seem to occur randomly across different tests every other run. I don't think disabling a specific test is helping much in this case.

I have gone ahead and disabled testing for x86_64-darwin entirely. It is still an improvement over the status quo which is "no testing at all for any platform", not to mention that x86_64-darwin is a dying platform, so what does it really matter..? 🤷 

Let's see what this yields.
