From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardware/nvidia-container-toolkit: mount `nvidia-driver/share`
Date: Mon, 27 May 2024 21:46:51 +0000
Message-ID: <314840.c2134076416@nixpkgs.nixlore.dev>
In-Reply-To: <314840@nixpkgs.nixlore.dev>
References: <314840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314840#issuecomment-2134076416
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way I'd approach this is I'd replace the bash+jq+template rendering with a single python script, that can parse both the nvidia-ctk-generated CDI config, and the exportReferencesGraph json, and then complete the CDI config's "mounts"

Sounds good to me. I am fine giving it a try in the future, not sure how the exportReferencesGraph json looks like but I'll explore that.
