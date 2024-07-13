From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Sat, 13 Jul 2024 11:30:44 +0000
Message-ID: <319809.c2226866044@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2226866044
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Fuuzetsu I had the same experience. Following advice from the wiki/manual I'd set `sound.enable` to `true` and so removing this line removed the (crashing) service, while having no effect on sound output.

I was trying to say that I haven't hsd this enabled in the first place and merely updating nixpkgs has started to cause the error. Maybe it's a different problem with the same symptom, unsure.
