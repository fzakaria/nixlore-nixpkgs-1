From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Fri, 18 Jul 2025 02:54:21 +0000
Message-ID: <414912.c3086496182@nixpkgs.nixlore.dev>
In-Reply-To: <414912@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#issuecomment-3086496182
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron

> Instead, what I'd like to do is lean into the curl proxy business and have this "builder" be a `makeSetupHook` instead, where it gets added to the relevant fetcher using `nativeBuildInputs`.

That's an interesting idea. How would you implement the `noTor` feature for a setup hook? Fetchers don't easily support adding arbitrary environment variables.
