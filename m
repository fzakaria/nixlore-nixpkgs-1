From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.mailhog: remove unsupported flags from sendmail & migrate to runTest
Date: Thu, 17 Apr 2025 06:37:30 +0000
Message-ID: <399113.c2811937491@nixpkgs.nixlore.dev>
In-Reply-To: <399113@nixpkgs.nixlore.dev>
References: <399113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399113#issuecomment-2811937491
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory it would be possible to add these options by patching dependencies in https://github.com/NixOS/nixpkgs/blob/c81648b875f518f19a6a9f065033b52054e8bb87/pkgs/by-name/ma/mailhog/0001-Add-go.mod-go.sum.patch#L30
and point to master of https://github.com/mailhog/mhsendmail .

I'm not sure how viable it is as there is a vendor directory. 
@Bot-wxt1221 I'm tagging you for a feedback because you're the last person touching the package.

Unfortunately I don't know much about packing go.
