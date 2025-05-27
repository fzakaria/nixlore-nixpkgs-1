From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mlt-7.32.0
Date: Tue, 27 May 2025 10:05:43 +0000
Message-ID: <411302.c2911943457@nixpkgs.nixlore.dev>
In-Reply-To: <411302@nixpkgs.nixlore.dev>
References: <411302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411302#issuecomment-2911943457
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's interesting is that, according to https://github.com/mltframework/mlt/discussions/1082#discussioncomment-12865384, it's not `mlt` that needs to be fixed, but rather `opencv`. For now, I'm going to revert the bump mentioned earlier. I'll check if I can do something on `opencv` to reintroduce the bump.
