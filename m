From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 12:52:35 +0000
Message-ID: <266167.c1801833965@nixpkgs.nixlore.dev>
In-Reply-To: <266167@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#issuecomment-1801833965
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt nvidia0 was missing, but it wasn't sufficient: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1793076146

This PR also removes PrivateDevices=, making DeviceAllow= a no-op?
