From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.garmin_connect: 0.2.22 -> 0.2.30
Date: Wed, 29 Jan 2025 11:41:11 +0000
Message-ID: <377725.c2621410547@nixpkgs.nixlore.dev>
In-Reply-To: <377725@nixpkgs.nixlore.dev>
References: <377725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377725#issuecomment-2621410547
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this fails in my HA installation because it fails to import `garminconnect` (which is clearly a dependency of this package) when loading.

:eyes:
