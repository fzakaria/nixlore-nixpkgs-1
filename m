From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: python3 -> python311
Date: Wed, 20 Nov 2024 06:33:35 +0000
Message-ID: <357355.c2487615582@nixpkgs.nixlore.dev>
In-Reply-To: <357355@nixpkgs.nixlore.dev>
References: <357355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357355#issuecomment-2487615582
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems gsutil still don't support python 3.12:
https://github.com/GoogleCloudPlatform/gsutil/blob/master/gsutil.py
