From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: PKG_CONFIG_PATH is not set properly
Date: Sat, 03 May 2025 09:30:55 +0000
Message-ID: <403540.c2848540125@nixpkgs.nixlore.dev>
In-Reply-To: <403540@nixpkgs.nixlore.dev>
References: <403540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403540#issuecomment-2848540125
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those really should just be unset, honestly. Building software in fhsenvs is not something we support or should encourage.
