From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: python3 -> python311
Date: Wed, 20 Nov 2024 09:54:32 +0000
Message-ID: <357355.c2488115025@nixpkgs.nixlore.dev>
In-Reply-To: <357355@nixpkgs.nixlore.dev>
References: <357355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357355#issuecomment-2488115025
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if this check is actually faulty https://github.com/GoogleCloudPlatform/gsutil/issues/1808 - Maybe we can patch out the check in gustily.py instead of reverting the sdk to an older python?
