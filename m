From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Thu, 13 Mar 2025 03:39:00 +0000
Message-ID: <388761.c2719758742@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2719758742
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing builds should be investigated. 

Aarch64 tests seem to fail? https://logs.ofborg.org/?key=nixos/nixpkgs.388761&attempt_id=36972dc9-0a96-4b3d-a89a-f76886c4b386

@ofborg build lanzaboote-tool
