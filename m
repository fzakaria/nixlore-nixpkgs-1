From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: don't check meta.isIbusEngine for ibus.engines elements
Date: Mon, 19 May 2025 17:46:05 +0000
Message-ID: <408518.rc2096225642@nixpkgs.nixlore.dev>
In-Reply-To: <408518.rc2094646798@nixpkgs.nixlore.dev>
References: <408518@nixpkgs.nixlore.dev> <408518.rc2094646798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408518#discussion_r2096225642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix

> isIbusEngine feels like a meta info

I kinda agree.

> the type of meta.isIbusEngine can be checked with checkMeta (does checkPassthru exist?)

Still, we have 45 languages and frameworks and 27 special packages documented in the Nixpkgs Reference Manual, and quite some of them have their own sets of modules or plugins. Are we going to register a meta-attribute for each of them?

BTW, attribute checking is one of the issue drv-parts (packages defined with modules) aim to address.
