From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopy: init at 2.0.0
Date: Tue, 01 Jul 2025 21:26:53 +0000
Message-ID: <421614.c3025587362@nixpkgs.nixlore.dev>
In-Reply-To: <421614@nixpkgs.nixlore.dev>
References: <421614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421614#issuecomment-3025587362
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two notes:
- There is a [MacOS release](https://github.com/analogdevicesinc/scopy/releases/tag/v2.0.0), however I have no Apple hardware on-hand to test with so I'm opting not to support darwin.
- I'm new to using Scopy and have only done preliminary tests with my ADALM2000 to verify functionality. I'll need to get more familiar with the software and verify behavior with lab equipment at my university to say this behaves as expected. That said, I do believe I've packaged this properly.
