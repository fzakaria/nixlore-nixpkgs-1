From: "podium868909" <podium868909@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-swap: init at v137 & llama-swap: init module
Date: Wed, 16 Jul 2025 08:58:00 +0000
Message-ID: <417516.c3077622885@nixpkgs.nixlore.dev>
In-Reply-To: <417516@nixpkgs.nixlore.dev>
References: <417516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417516#issuecomment-3077622885
X-GitHub-Login: podium868909
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i've changed ``linux`` to ``unix`` :smile: 
>An alternative approach is just to do the package first (which is rather uncontroversial) while we hammer out the details of the nixos module.

Would it be possible for the module to be on _both_ home-manager and on nixos at the same time? (system service on nixos here and user service via home-manager)

I think that a common use case for llama-swap are home servers where there usually isn't a need for it to be a user service.

This would allow more convenience and flexibility for users to choose which type they want :smiley:
