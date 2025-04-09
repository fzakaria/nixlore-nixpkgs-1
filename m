From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pinchflat
Date: Wed, 09 Apr 2025 04:55:32 +0000
Message-ID: <351127.c2788279156@nixpkgs.nixlore.dev>
In-Reply-To: <351127@nixpkgs.nixlore.dev>
References: <351127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351127#issuecomment-2788279156
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm struggling with getting the downloaded files accessible outside of pinchflat itself. The default mediaDir value is in a (private) state directory, but when I set it to another folder pinchflat won't download anything?

Just a hunch: might be a permissions issue. Make sure the media dir is writeable by pinchflat.

But in any case, what do the logs say? They are actually really explicit about these things
