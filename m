From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: az ml (azure-cli-extension ml)
Date: Thu, 17 Apr 2025 12:40:24 +0000
Message-ID: <376459.c2812742549@nixpkgs.nixlore.dev>
In-Reply-To: <376459@nixpkgs.nixlore.dev>
References: <376459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376459#issuecomment-2812742549
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension broke sometimes the `az` command due to dependency issues with `marshmallow`. Is this the error you got?

See https://github.com/Azure/azure-sdk-for-python/issues/39039, https://github.com/Azure/azure-sdk-for-python/issues/40565 and https://github.com/Azure/azure-cli-extensions/issues/8667
