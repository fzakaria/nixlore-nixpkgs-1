From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Wed, 30 Jul 2025 07:18:20 +0000
Message-ID: <424306.c3135137662@nixpkgs.nixlore.dev>
In-Reply-To: <424306@nixpkgs.nixlore.dev>
References: <424306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424306#issuecomment-3135137662
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. I am wondering if it wouldn't be a good idea to have one file per font. WDYT ?

That may create unnecessary maintenance burden to be honest. These fonts are simple enough to have a common derivation for building them. 

> 3\. Is using `symlinkJoin` a good practice when it comes to provide multiple fonts at once

I have no idea to be honest.
