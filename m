From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Fri, 26 Apr 2024 09:00:42 +0000
Message-ID: <306616.c2078954812@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2078954812
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Princemachiavelli Thanks for your review. 
Added the `pos` back.
But I'd prefer to keep the `-ga` suffix to clarify which version we're using. Looking at https://github.com/openjdk/jdk22u/tags, there are many jdk-22+XX builds. In my opinion, the -ga suffix makes it clearer which specific version we're referring to.
