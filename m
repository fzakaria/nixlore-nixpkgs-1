From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add missing pyqrcode to otp component
Date: Mon, 27 Nov 2023 10:51:22 +0000
Message-ID: <270271.c1827595938@nixpkgs.nixlore.dev>
In-Reply-To: <270271@nixpkgs.nixlore.dev>
References: <270271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270271#issuecomment-1827595938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please post the traceback.

I don't have that anymore but pyqrcode is only imported in one place in hass it must have been this piece of code https://github.com/home-assistant/core/blob/2023.11.2/homeassistant/auth/mfa_modules/totp.py#L39

> based on component manifests.

The auth manifest is missing pyqrcode https://github.com/home-assistant/core/blob/2023.11.2/homeassistant/components/auth/manifest.json so we probably need to PR that.
