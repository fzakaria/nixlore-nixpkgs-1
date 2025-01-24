From: "daniel-naegele" <daniel-naegele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Fri, 24 Jan 2025 17:48:08 +0000
Message-ID: <373785.c2613079012@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2613079012
X-GitHub-Login: daniel-naegele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested your update and it is working - thank you :)

The issue for you was that you either have to use the `-u` flag to search for an USB device or be already connected with an Android Device per ADB. I confirmed, that the `DHU` is running and can be connected to with a phone.
