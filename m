From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix gsutil
Date: Thu, 21 Nov 2024 23:16:22 +0000
Message-ID: <358015.c2492546544@nixpkgs.nixlore.dev>
In-Reply-To: <358015@nixpkgs.nixlore.dev>
References: <358015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358015#issuecomment-2492546544
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the source code is bundled in a package (google-cloud-sdk) where the location of the file is in a different location than the source repo (gsutil). So I cannot use the fetchPatch.
