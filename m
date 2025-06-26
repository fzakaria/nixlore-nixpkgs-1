From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 26 Jun 2025 08:50:46 +0000
Message-ID: <418473.c3007711115@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3007711115
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please try again with Floorp 11.28.0? Available on master (#419500), release-25.05 (#419701) and release-24.11 (#419700).

Doesn't seem like a Floorp-specific bug (as firefox-esr is also affected) and 11.28.0 updated the Firefox base, including some YouTube-specific commit (although sad that such workarounds for broken websites are even needed)
