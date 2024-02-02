From: "Prunkles" <Prunkles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add `/` before `base_address` for better nuget implementation support
Date: Fri, 02 Feb 2024 19:17:25 +0000
Message-ID: <277702.c1924525466@nixpkgs.nixlore.dev>
In-Reply-To: <277702@nixpkgs.nixlore.dev>
References: <277702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277702#issuecomment-1924525466
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably we should look at the last character of the URL, and if it's not `/` then append it
> 
> But I believe it's still pretty safe to deal with double `//` sometimes

Anyway, done
