From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Add hook for rewriting/filtering URLs
Date: Mon, 02 Jun 2025 18:06:36 +0000
Message-ID: <410186.r2889442479@nixpkgs.nixlore.dev>
In-Reply-To: <410186@nixpkgs.nixlore.dev>
References: <410186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410186#pullrequestreview-2889442479
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm amenable to this feature. 

I do wonder if it's not going to be thorough enough for the stated usecase. Will you actually need to reach into the derivation and mutate (say) the environment variables also? I suspect you will, in order to set environment variables needed by proxies and the like.

If that's the case, you're going to be looking for a heavier hammer than this. We have those hammers! We can make that work!

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
