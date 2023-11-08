From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 02:42:24 +0000
Message-ID: <266167.c1800920205@nixpkgs.nixlore.dev>
In-Reply-To: <266167@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#issuecomment-1800920205
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Presuming we manage to keep `PrivateDevices=` and extend `DeviceAllow=`, and) Seeing how the error is device/driver dependent, maybe we should add a hint in the options manual so that people still know which option to disable if this occurs again
