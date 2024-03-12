From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 12 Mar 2024 12:17:02 +0000
Message-ID: <290808.c1991519408@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1991519408
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we maybe need xcode additionally to xcbuild?

I think they are mutually exclusive. The experience of using Xcode with nixpkgs is really poor (it's not nixpkgs fault).
We should only resort to Xcode if we can't get the build going with `xcbuild`.
