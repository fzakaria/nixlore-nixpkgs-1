From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Thu, 23 May 2024 11:13:48 +0000
Message-ID: <308059.c2126849368@nixpkgs.nixlore.dev>
In-Reply-To: <308059@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#issuecomment-2126849368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume we don't just replace the old names because of backwards compatibility? 

DId you think about how we can avoid that? Maybe set the new options by default to false for old projects where they don't work?
