From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cached-property: 1.5.2 -> 2.0.1
Date: Sat, 09 Nov 2024 18:56:44 +0000
Message-ID: <353650.c2466410917@nixpkgs.nixlore.dev>
In-Reply-To: <353650@nixpkgs.nixlore.dev>
References: <353650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353650#issuecomment-2466410917
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Could we test if the disabled test is fixed (per https://github.com/pydanny/cached-property/issues/131#issuecomment-2457940473)?
2. Looks like we need to relax tarturo's dependency on cached-property.
