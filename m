From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ibus: `i18n.inputMethod.ibus.engines` doesn't provide specified input sources for GNOME
Date: Sun, 18 May 2025 14:08:07 +0000
Message-ID: <408382.c2889012116@nixpkgs.nixlore.dev>
In-Reply-To: <408382@nixpkgs.nixlore.dev>
References: <408382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408382#issuecomment-2889012116
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `i18n.inputMethod.enable = true` fixes this. This is mentioned in the NixOS manual. Maybe we can make it more clear.

Ah, yes. There was an interface change in commit bcc7eff2c580649de8f8c92faf0fc64141f7f026 in PR #310708 that introduces both `i18n.inputMethods.enable` and `i18n.inputMethods.type` instead of the deprecated `i18n.inputMethods.enabled`. I thought that it were merely a renaming from `enabled` to `type`.

That's a reasonable change.
