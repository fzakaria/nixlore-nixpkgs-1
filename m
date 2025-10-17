From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 17 Oct 2025 08:14:18 +0000
Message-ID: <406725.c3414358090@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3414358090
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @different-error , looks like v4.2.0 has released. I tried it locally, and the CLI seems to be working well just the same:

Thanks for the hashes.

> perhaps we could also start a separate PR to begin packaging the new GUI that NordVPN open sourced with v4.2.0:

Sounds good, I can (eventually..) start a draft PR or two for GUI and meshnet support. Looks like they use flutter and I can't find documentation for `buildFlutterApplication` but I can try to figure something out!
