From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: improve parallel fetching and add timeout
Date: Thu, 24 Apr 2025 19:39:29 +0000
Message-ID: <400865.c2828677232@nixpkgs.nixlore.dev>
In-Reply-To: <400865@nixpkgs.nixlore.dev>
References: <400865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400865#issuecomment-2828677232
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to request a review manually, because it seems like the `ci/OWNERS` file is not cascading.

https://github.com/NixOS/nixpkgs/blob/451aea47ecd14be0ac980fa9eaba95c1c8451b00/ci/OWNERS#L194-L195

The others should probably also be added to the second line in the linked section above.

(Or maybe the easiest thing would be for me to just add myself as an owner for the whole of build-support/rust)
