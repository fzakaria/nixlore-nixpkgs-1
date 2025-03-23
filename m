From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor fails for duplicate versions of same crate
Date: Sun, 23 Mar 2025 23:03:31 +0000
Message-ID: <359340.c2746529865@nixpkgs.nixlore.dev>
In-Reply-To: <359340@nixpkgs.nixlore.dev>
References: <359340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359340#issuecomment-2746529865
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. It's both an electron app and a tauri app, but it is currently packaged as an electron app. I'm assuming building the tauri app would be better, but you aren't able to due to the duplication.
