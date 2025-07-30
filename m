From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Wed, 30 Jul 2025 09:26:39 +0000
Message-ID: <418473.c3135511522@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3135511522
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try out 11.29.0 which is available on master (https://github.com/NixOS/nixpkgs/pull/429058) & release-25.05 (https://github.com/NixOS/nixpkgs/pull/429123). This includes an update to the Firefox base, and as vanilla Firefox is also affected by this according to above reports, might fix it.
