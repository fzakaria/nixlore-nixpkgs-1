From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/generic: take a `kernelTarget` argument
Date: Thu, 08 Feb 2024 04:39:27 +0000
Message-ID: <287122.c1933352921@nixpkgs.nixlore.dev>
In-Reply-To: <287122@nixpkgs.nixlore.dev>
References: <287122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287122#issuecomment-1933352921
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius It would be great to have the changes from https://github.com/NixOS/nixpkgs/pull/277975 incorporated here as well

I recommend reading the initial PR :). Enabling ZBOOT is the trivial part of this. Fixing the layering violation is the hard part and then whatever can be done about ZBOOT. This will take time though to get this right without breaking the existing builds.
