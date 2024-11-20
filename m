From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: python3 -> python311
Date: Wed, 20 Nov 2024 11:24:10 +0000
Message-ID: <357355.c2488321153@nixpkgs.nixlore.dev>
In-Reply-To: <357355@nixpkgs.nixlore.dev>
References: <357355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357355#issuecomment-2488321153
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems we should be able to patch it out:
https://github.com/GoogleCloudPlatform/gsutil/pull/1797#issuecomment-2424137557

In the meantime while waiting for their update to fully support 3.12.

It has not been less supported than now before the version check and I guess 3.12 has been used for a while...
