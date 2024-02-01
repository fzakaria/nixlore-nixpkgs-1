From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.7.1 -> 11.9.0
Date: Thu, 01 Feb 2024 21:41:24 +0000
Message-ID: <281538.c1922296168@nixpkgs.nixlore.dev>
In-Reply-To: <281538@nixpkgs.nixlore.dev>
References: <281538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281538#issuecomment-1922296168
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please update to 11.8.2 and report back.

Have done that locally already, but the wrapper segfaults on start - but not the unwrapped binary itself if started directly. Didn't really have to time to investigate this further yet, due to finals & now FOSDEM this weekend. 
Going to dedicate some next at the start of next week - nothing critical was fixed according to upstream, it's basically more of a feature release.
