From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Fri, 28 Mar 2025 09:18:43 +0000
Message-ID: <392992.c2760646501@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2760646501
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not seeing anything out of the ordinary in the diff tho. Seems like `utf8proc` maybe should have been a `propagatedBuildInput` instead(?), but the rest doesn’t seem touched.
