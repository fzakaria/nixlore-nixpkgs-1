From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Tue, 24 Jun 2025 15:27:28 +0000
Message-ID: <419596.c3000963995@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3000963995
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report. I only have actual x86_64-linux and x86_64-darwin devices. Other tests were run only on GHA runners.
I've checked, and Arm on Intel (x86_64-linux) and Intel on Intel (x86_64-linux, x86_64-darwin) work on my devices.
Your environment appears to be Arm on Arm (aarch64-darwin). Unfortunately, I don't have a device to test that configuration.
