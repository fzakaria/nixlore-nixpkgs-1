From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: build with correct passwd path
Date: Wed, 01 May 2024 22:03:19 +0000
Message-ID: <308325.c2089207157@nixpkgs.nixlore.dev>
In-Reply-To: <308325@nixpkgs.nixlore.dev>
References: <308325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308325#issuecomment-2089207157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this is a change to openssh which requires massive rebuilds

That was true in the past but we are now below 500 rebuilds which is generally fine to go master. The general rule of thumb is, that when the rebuild counts are red, it needs to to go to staging.
