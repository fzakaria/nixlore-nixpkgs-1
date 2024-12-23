From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.9.0
Date: Mon, 23 Dec 2024 12:55:34 +0000
Message-ID: <367376.c2559659811@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376#issuecomment-2559659811
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice stuff! I tested it and it works :+1: 

@maxammann raised a point in the previous PR that PrusaSlicer exhibits a bug with downloading for Curl versions newer than 7.88.1. Seeing how it's already broken in the current `2.8.0` package in `nixpkgs`, I think we can leave it as-is for this PR and then discuss overriding the Curl dependency in a followup PR.
