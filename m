From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 24 Mar 2025 20:42:34 +0000
Message-ID: <388735.c2749346917@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#issuecomment-2749346917
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  export HF_HUB_OFFLINE=1 
> export TRANSFORMERS_OFFLINE=1

i do believe this may make the modules completely offline if they were tested for like fine tuning as it require to download the model or training set or so, idk but just to make sure this isn't global and it's just runtime during installation checks.
