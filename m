From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add missing pyqrcode to otp component
Date: Mon, 27 Nov 2023 16:15:58 +0000
Message-ID: <270271.c1828157087@nixpkgs.nixlore.dev>
In-Reply-To: <270271@nixpkgs.nixlore.dev>
References: <270271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270271#issuecomment-1828157087
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/core/blob/2023.11.2/homeassistant/auth/mfa_modules/totp.py#L22

I think we need to understand how and where that gets used.

Edit: Clearly installed at runtime, when used. Annoying. They will not accept a PR for this, so please don't try.
