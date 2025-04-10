From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages "The version xx is missing in paclage addons"
Date: Thu, 10 Apr 2025 08:07:20 +0000
Message-ID: <397610.c2791917281@nixpkgs.nixlore.dev>
In-Reply-To: <397610@nixpkgs.nixlore.dev>
References: <397610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397610#issuecomment-2791917281
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`useGoogleTVAddOns = true;` -- these are only supported for specific SDK versions. Try removing this.
