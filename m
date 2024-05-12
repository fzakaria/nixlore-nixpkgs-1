From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Sun, 12 May 2024 11:23:49 +0000
Message-ID: <297933.c2106213249@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2106213249
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcusramberg thank you for testing. It was working for all the components I tested earlier. But seems there might be some details that are affected on component level. 

I managed to get the same error with the component you tried.

I will have to investigate and perhaps make a test that installs "all" the components just to verify the solution is solid.
