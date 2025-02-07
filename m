From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Fri, 07 Feb 2025 16:14:36 +0000
Message-ID: <373576.r2602178080@nixpkgs.nixlore.dev>
In-Reply-To: <373576@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#pullrequestreview-2602178080
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! I agree that it might not be worth it to use the environment variables vs. the XML, considering that the API key isn't really secret that way.

I also assume this could fairly trivially be ported over to radarr & co. once it gets merged.

Reviewed-by: pta2002 <pta2002@users.noreply.github.com>
