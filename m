From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Sat, 25 May 2024 15:24:20 +0000
Message-ID: <284085.c2131308302@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-2131308302
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My best guess is that the Mesa driver mismatch might be the reason why GPU acceleration doesn't work

Yes that's expected. You'll get errors like this too if you are using Chromium browsers from unstable on stable NixOS system. 

It will be fixed once this is merged and used like a normal package from nixpkgs.
