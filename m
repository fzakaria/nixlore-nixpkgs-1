From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert 376988
Date: Wed, 05 Feb 2025 23:09:23 +0000
Message-ID: <379615.c2638236830@nixpkgs.nixlore.dev>
In-Reply-To: <379615@nixpkgs.nixlore.dev>
References: <379615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379615#issuecomment-2638236830
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther: have a look at https://github.com/NixOS/nixpkgs/compare/master...yuyuyureka:nixpkgs:nixpkgs-unelaborated-platforms for a way to re-use the definitions of the hostPlatform option in a new option exposing the unelaborated platform. Not saying it's perfect, but maybe something to start with :)
