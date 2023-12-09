From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby: init at 0.6.0
Date: Sat, 09 Dec 2023 03:16:23 +0000
Message-ID: <272948.c1848199486@nixpkgs.nixlore.dev>
In-Reply-To: <272948@nixpkgs.nixlore.dev>
References: <272948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272948#issuecomment-1848199486
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work for me however it shows New version (v0.6.0) available

Good point. I'll try to fix that by getting the builder to know its own version. Thanks for the review. I'll adjust for the other things as well.

Also noting that this build doesn't even attempt to use cuda... It would be handy to reuse the stuff from `llama-cpp` package but it looks hard to get that wired into the tappy build. I'll leave that for future work.
