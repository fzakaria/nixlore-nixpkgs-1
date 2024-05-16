From: "nmittler" <nmittler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 19:04:34 +0000
Message-ID: <312273.c2115992391@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2115992391
X-GitHub-Login: nmittler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes that's generally the way I do it. Just enter e.g. an empty hash hash = ""; then build and when it errors it should tell you the correct hash to use.

I was hoping I'd get the error on CI by not updating the hash? If not, I can set it to "". This is my first contribution and wasn't sure if there's an easy way to test this locally.
