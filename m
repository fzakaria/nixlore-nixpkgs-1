From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: drm:amdgpu_device_ip_resume_phase2 fails on suspend/resume
Date: Tue, 27 Feb 2024 13:54:44 +0000
Message-ID: <287586.c1966603267@nixpkgs.nixlore.dev>
In-Reply-To: <287586@nixpkgs.nixlore.dev>
References: <287586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287586#issuecomment-1966603267
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream is working on this: https://gitlab.freedesktop.org/drm/amd/-/issues/3208

And it also looks like you could help get it fixed by testing the suggested patch.
