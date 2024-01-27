From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix appliance-repart-image NixOS VM test
Date: Sat, 27 Jan 2024 08:16:38 +0000
Message-ID: <284174.c1913073738@nixpkgs.nixlore.dev>
In-Reply-To: <284174@nixpkgs.nixlore.dev>
References: <284174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284174#issuecomment-1913073738
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like the wrong fix. The test is showing a real failure! Namely that we can't boot images that repart poops out. Ovmf is widely used. If ovmf can't boot these images then that's a true failure. We shouldn't change the test to hide this. We should fix systemd or ovmf instead.
