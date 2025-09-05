From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Fri, 05 Sep 2025 00:38:21 +0000
Message-ID: <404663.c3256614627@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3256614627
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there should be a manual option to enable secure boot. Tying the secure boot availability to the activation of unfree packages while technically sound, is unintuitive from a user's perspective and may result in user confusion. I say we stick with the principle of least astonishment and have a toggle that enables it as well as a warning that gets thrown if secure boot is enabled and unfree packages arent enabled, something like "The Secure Boot feature of Ventoy requires proprietary binaries. Refusing to evaluate. To enable secure boot you must set unfree packages to true" or something to that effect.
