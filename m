From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Thu, 20 Mar 2025 20:21:24 +0000
Message-ID: <391415.c2741574825@nixpkgs.nixlore.dev>
In-Reply-To: <391415@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#issuecomment-2741574825
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @HeitorAugustoLN @ethancedwards8 @JohnRTitor This PR is ready for a review, afterwards I plan to create another PR where I'll add `services.bitbox-bridge` functionality for:

- `services.bitbox-bridge.enable`
- `services.bitbox-bridge.port`
- `services.bitbox-bridge.runOnMount`

Thus I appreciate if we could review/merge this PR as early as possible, at your convenience ;)
