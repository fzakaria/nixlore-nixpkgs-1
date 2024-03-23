From: "Interpause" <Interpause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipx, missing "test_skip_maintenance" from disabledTests
Date: Sat, 23 Mar 2024 20:41:24 +0000
Message-ID: <298439.c2016597878@nixpkgs.nixlore.dev>
In-Reply-To: <298439@nixpkgs.nixlore.dev>
References: <298439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298439#issuecomment-2016597878
X-GitHub-Login: Interpause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its only "test_skip_maintenance" that is missing, the build was successful after i figured out how overridePythonAttrs worked, im new to nix.
